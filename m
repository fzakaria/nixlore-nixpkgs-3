From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.monty: init at 1.0.2
Date: Sat, 23 Jun 2018 16:02:30 +0000
Message-ID: <42367.c399689053@nixpkgs.nixlore.dev>
In-Reply-To: <42367@nixpkgs.nixlore.dev>
References: <42367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42367#issuecomment-399689053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42367&attempt_id=400dc139-4f05-48f2-b76e-09d4772b4906)

Attempted: pythonPackages.monty, python3Packages.monty

Partial log (click to expand)
```
        1    0.000    0.000    0.000    0.000 {built-in method builtins.exec}
        1    0.000    0.000    0.000    0.000 test_functools.py:715(main)
        1    0.000    0.000    0.000    0.000 <string>:1(<module>)
        1    0.000    0.000    0.000    0.000 {method 'disable' of '_lsprof.Profiler' objects}
        1    0.000    0.000    0.000    0.000 {built-in method sys.exit}


command: ['sleep', '0.5'], retcode: 0
/nix/store/1w3hy92fqyylgqm3ynw6afxl7wrn61xz-python2.7-monty-1.0.2
/nix/store/kbqvq99b7wyni69mldbqbqz7h9qvqkkd-python3.6-monty-1.0.2
```
