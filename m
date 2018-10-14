From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.14 -> 1.0.15
Date: Sun, 14 Oct 2018 12:56:55 +0000
Message-ID: <48399.c429624320@nixpkgs.nixlore.dev>
In-Reply-To: <48399@nixpkgs.nixlore.dev>
References: <48399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48399#issuecomment-429624320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48399&attempt_id=237d015b-aca1-4776-8317-321c32272358)

Attempted: mdp

Partial log (click to expand)
```
install -m 644 mdp.1 /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15/share/man/man1/mdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15
shrinking /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15/bin/mdp
gzipping man pages under /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15/bin
patching script interpreter paths in /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15
checking for references to /build in /nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15...
/nix/store/7yvh2gw0d5a229vzpr6wxm4cgd9d9n19-mdp-1.0.15
```
