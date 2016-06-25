From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh: 0.3.4 -> 0.4.1
Date: Sat, 25 Jun 2016 17:17:07 +0000
Message-ID: <16498.c228559599@nixpkgs.nixlore.dev>
In-Reply-To: <16498@nixpkgs.nixlore.dev>
References: <16498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16498#issuecomment-228559599
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some errors when building, but it seems to work anyway.

```
................................................................xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
NameError: name 'bar' is not defined
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
NameError: name 'bar' is not defined
....AssertionError
Could not load xonsh config.
.json.decoder.JSONDecodeError: Expecting ',' delimiter: line 1 column 17 (char 16)
Xonsh config file is not valid JSON.
.total 124
-rw-r--r-- 1 nixbld nixbld 26529 Jan  2  1980 CHANGELOG.rst
-rw-r--r-- 1 nixbld nixbld 14499 Jan  2  1980 CONTRIBUTING.rst
-rw-r--r-- 1 nixbld nixbld    17 Jan  2  1980 MANIFEST.in
-rw-r--r-- 1 nixbld nixbld  1135 Jan  2  1980 README.rst
drwxr-xr-x 1 nixbld nixbld    50 Jun 25 16:45 __pycache__
-rwxr-xr-x 1 nixbld nixbld 11898 Jan  2  1980 amalgamate.py
lrwxrwxrwx 1 nixbld nixbld    13 Jan  2  1980 appveyor.yml -> .appveyor.yml
lrwxrwxrwx 1 nixbld nixbld    12 Jan  2  1980 binstar.yml -> .binstar.yml
drwxr-xr-x 1 nixbld nixbld    64 Jun 25 16:45 build
-rw-r--r-- 1 nixbld nixbld   136 Jan  2  1980 codecov.yml
drwxr-xr-x 1 nixbld nixbld    56 Jun 25 16:45 dist
drwxr-xr-x 1 nixbld nixbld   750 Jan  2  1980 docs
-rw-r--r-- 1 nixbld nixbld  1573 Jan  2  1980 license
-rw-r--r-- 1 nixbld nixbld  3114 Jan  2  1980 logo.txt
drwxr-xr-x 1 nixbld nixbld    24 Jan  2  1980 news
-r--r--r-- 1 nixbld nixbld   164 Jun 25 16:45 nix_run_setup.py
drwxr-xr-x 1 nixbld nixbld    74 Jan  2  1980 recipe
-rwxr-xr-x 1 nixbld nixbld  4919 Jan  2  1980 release.xsh
-rw-r--r-- 1 nixbld nixbld    35 Jan  2  1980 requirements-docs.txt
-rw-r--r-- 1 nixbld nixbld    52 Jan  2  1980 requirements-tests.txt
drwxr-xr-x 1 nixbld nixbld    40 Jan  2  1980 scripts
-rwxr-xr-x 1 nixbld nixbld  7768 Jan  2  1980 setup.py
drwxr-xr-x 1 nixbld nixbld   842 Jun 25 16:46 tests
lrwxrwxrwx 1 nixbld nixbld    11 Jan  2  1980 travis.yml -> .travis.yml
drwxr-xr-x 1 nixbld nixbld  1084 Jun 25 16:45 xonsh
-rwxr-xr-x 1 nixbld nixbld  1540 Jan  2  1980 xonsh-in-docker.py
drwxr-xr-x 1 nixbld nixbld   136 Jun 25 16:45 xonsh.egg-info
drwxr-xr-x 1 nixbld nixbld    74 Jan  2  1980 xontrib
lrwxrwxrwx 1 nixbld nixbld    19 Jan  2  1980 xontribs.json -> xonsh/xontribs.json
.................................................................................Generating LALR tables
WARNING: 92 shift/reduce conflicts
WARNING: 9 reduce/reduce conflicts
WARNING: reduce/reduce conflict in state 74 resolved using rule (test_or_star_expr -> test)
WARNING: rejected rule (testlist -> test) in state 74
WARNING: reduce/reduce conflict in state 173 resolved using rule (test_or_star_expr -> test)
WARNING: rejected rule (testlist -> test) in state 173
WARNING: reduce/reduce conflict in state 245 resolved using rule (string_tok -> STRING)
WARNING: rejected rule (subproc_arg_part -> STRING) in state 245
..................................................................................................................................................................................................
xonsh: subprocess mode: command not found: the
Did you mean one of the following?
    tee:  Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tee
    tr:   Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tr)
    sh:   Command (/nix/store/hbgd7mbpylfz6zxj5bkdyi07yag77b8l-bash-4.3-p42/bin/sh)
    tty:  Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tty)
    tac:  Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tac)
KeyError: 'Unknown environment variable: $XONSH_INTERACTIVE'
.
xonsh: subprocess mode: command not found: the
Did you mean one of the following?
    tee:  Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tee)
    tr:   Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tr)
    sh:   Command (/nix/store/hbgd7mbpylfz6zxj5bkdyi07yag77b8l-bash-4.3-p42/bin/sh)
    tty:  Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tty)
    tac:  Command (/nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/tac)
KeyError: 'Unknown environment variable: $XONSH_INTERACTIVE'
.KeyError: 'Unknown environment variable: $XONSH_INTERACTIVE'
........................................................................xonsh: $XONSH_TRACEBACK_LOGFILE must be a filepath pointing to a file that either exists and is writable or that can be cr
xonsh: $XONSH_TRACEBACK_LOGFILE must be a filepath pointing to a file that either exists and is writable or that can be created.
xonsh: $XONSH_TRACEBACK_LOGFILE must be a filepath pointing to a file that either exists and is writable or that can be created.
xonsh: $XONSH_TRACEBACK_LOGFILE must be a filepath pointing to a file that either exists and is writable or that can be created.
..............
----------------------------------------------------------------------
Ran 949 tests in 29.496s

OK
```
