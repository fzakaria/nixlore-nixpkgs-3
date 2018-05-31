From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.10 -> 0.23.11
Date: Thu, 31 May 2018 03:38:03 +0000
Message-ID: <41271.c393391450@nixpkgs.nixlore.dev>
In-Reply-To: <41271@nixpkgs.nixlore.dev>
References: <41271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41271#issuecomment-393391450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41271&attempt_id=ec7b8349-d226-46ca-9213-5313857e6b3f)

Attempted: p11-kit

Partial log (click to expand)
```
/nix/store/zlnhs51b0yvhk1q0w9ad05189nbdj7fy-p11-kit-0.23.11/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zlnhs51b0yvhk1q0w9ad05189nbdj7fy-p11-kit-0.23.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev
shrinking /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev/bin/trust
shrinking /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev/bin/p11-kit
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev/lib  /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev/bin
patching script interpreter paths in /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev
checking for references to /build in /nix/store/1g2zf92b608wb9mif7l8l420b0g46ksz-p11-kit-0.23.11-dev...
/nix/store/zlnhs51b0yvhk1q0w9ad05189nbdj7fy-p11-kit-0.23.11
```
