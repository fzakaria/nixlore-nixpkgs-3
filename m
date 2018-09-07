From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Fri, 07 Sep 2018 09:49:38 +0000
Message-ID: <46220.c419386608@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-419386608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=540817a4-e344-4c89-a505-89fad890db3d)

Attempted: p11-kit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gyc2xk4zqazarwilqqk2ryazkafvzv3c-p11-kit-0.23.14/lib  /nix/store/gyc2xk4zqazarwilqqk2ryazkafvzv3c-p11-kit-0.23.14/libexec
patching script interpreter paths in /nix/store/gyc2xk4zqazarwilqqk2ryazkafvzv3c-p11-kit-0.23.14
checking for references to /build in /nix/store/gyc2xk4zqazarwilqqk2ryazkafvzv3c-p11-kit-0.23.14...
shrinking RPATHs of ELF executables and libraries in /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev
shrinking /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev/bin/p11-kit
shrinking /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev/bin/trust
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev/lib  /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev/bin
patching script interpreter paths in /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev
checking for references to /build in /nix/store/j7mbysjqx991zcj5m2nckdhx31qx8zpg-p11-kit-0.23.14-dev...
```
