From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Sun, 20 May 2018 01:30:56 +0000
Message-ID: <40771.c390451057@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#issuecomment-390451057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40771&attempt_id=4b8510fc-65c2-40be-9ea1-a541177bdb24)

Attempted: standard-tar

Partial log (click to expand)
```
        ==> GENERATING include file "../incs/aarch64-linux-cc/align.h"
/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash: line 1: OBJ/aarch64-linux-cc/align_test: No such file or directory
/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash: line 2: OBJ/aarch64-linux-cc/align_test: No such file or directory
make[2]: *** [../RULES/rules.inc:50: ../incs/aarch64-linux-cc/align.h] Error 127
make[2]: Leaving directory '/build/star-1.5.3/inc'
make[1]: *** [../RULES/rules.mks:23: install] Error 2
make[1]: Leaving directory '/build/star-1.5.3/inc'
make: *** [RULES/rules1.dir:25: install] Error 2
builder for '/nix/store/rp9b32a796ikyb2cghijyzn99c56k4zf-star-1.5.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/rp9b32a796ikyb2cghijyzn99c56k4zf-star-1.5.3.drv' failed
```
