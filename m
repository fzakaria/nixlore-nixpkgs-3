From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Fri, 09 Feb 2018 01:24:44 +0000
Message-ID: <34647.c364305859@nixpkgs.nixlore.dev>
In-Reply-To: <34647@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#issuecomment-364305859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34647&attempt_id=40991f8e-e42a-4e68-bcef-e36f743c82c4)

Partial log (click to expand)
```

=========================== slowest 5 test durations ===========================
1.14s call     src/tests/test_module.py::test_assembly_load_thread_safety
1.10s call     src/tests/test_thread.py::test_python_thread_calls_to_clr
0.79s call     src/tests/test_compat.py::test_multiple_imports
0.35s call     src/tests/test_sysargv.py::test_sys_argv_state
0.23s call     src/tests/test_module.py::test_preload_var
[32m[1m==================== 359 passed, 7 skipped in 7.04 seconds =====================[0m
/nix/store/x12604vz9srbypq2qfddzsmwcpa2kgn6-python2.7-pythonnet-2.3.0
/nix/store/l8pra48ssiqhy9lpzqq0y3bg7x4rbf7r-python3.6-pythonnet-2.3.0
```
