From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.monty: init at 1.0.2
Date: Sat, 23 Jun 2018 16:01:47 +0000
Message-ID: <42367.c399688995@nixpkgs.nixlore.dev>
In-Reply-To: <42367@nixpkgs.nixlore.dev>
References: <42367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42367#issuecomment-399688995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42367&attempt_id=a60fd232-e1d9-436e-a190-b18be938774f)

Attempted: pythonPackages.monty, python3Packages.monty

Partial log (click to expand)
```
   ncalls  tottime  percall  cumtime  percall filename:lineno(function)
        1    0.000    0.000    0.000    0.000 {built-in method builtins.exec}
        1    0.000    0.000    0.000    0.000 test_functools.py:715(main)
        1    0.000    0.000    0.000    0.000 <string>:1(<module>)
        1    0.000    0.000    0.000    0.000 {method 'disable' of '_lsprof.Profiler' objects}
        1    0.000    0.000    0.000    0.000 {built-in method sys.exit}


/nix/store/g8i3a1hkmd2jb86qb47aqdxy1srlc3zv-python2.7-monty-1.0.2
/nix/store/7bk8bixvnaavz3cnz24gc5pvn5b19qcr-python3.6-monty-1.0.2
```
