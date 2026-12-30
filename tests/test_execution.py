def checked_output(run_nara, source, backend):
    result = run_nara(source, backend)
    assert result.returncode == 0, result.stderr.decode(errors="replace")
    assert result.stderr == b""
    return result.stdout


def test_execution(execution_case, run_nara, pytestconfig):
    source, backend = execution_case
    output = checked_output(run_nara, source, backend)
    golden = source.with_suffix(".txt")
    shared = source.parent.name in ("shared", "native")

    if pytestconfig.getoption("--update-golden"):
        if shared:
            assert output == checked_output(run_nara, source, "interpreter")
        golden.write_bytes(output)
    else:
        assert golden.is_file(), f"Missing expected stdout: {golden}"
        assert output == golden.read_bytes()
