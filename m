From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vale: init at 0.10.1
Date: Sun, 11 Mar 2018 13:35:27 +0000
Message-ID: <36775.c372116057@nixpkgs.nixlore.dev>
In-Reply-To: <36775@nixpkgs.nixlore.dev>
References: <36775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36775#issuecomment-372116057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36775&attempt_id=27864ea0-edd0-4079-9a68-55be54f9c6d9)

Attempted: vale

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/github.com/jdkato/regexp/export.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/77qr4paailczvb2jl2s9grgpqz8fxp8p-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/github.com/gobwas/glob/bench.sh: interpreter directive changed from " /bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/5278yjpvaynd2rsf175s3dxzx9zmrgs8-vale-0.10.1-bin
```
