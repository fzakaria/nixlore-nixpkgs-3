From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-index: backport version bump and build fix
Date: Thu, 25 Oct 2018 17:31:14 +0000
Message-ID: <49109.c433138806@nixpkgs.nixlore.dev>
In-Reply-To: <49109@nixpkgs.nixlore.dev>
References: <49109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49109#issuecomment-433138806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49109&attempt_id=ff35cf68-2f9f-41b7-a06b-8a9f4a6b1a61)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2
shrinking /nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2/bin/nix-locate
shrinking /nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2/bin/nix-index
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2
/nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2...
/nix/store/qfghpf9bdbf4cmnlmk1nqhcsnw7nhh4h-nix-index-0.1.2
```
