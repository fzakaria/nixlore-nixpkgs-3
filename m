From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2: revive musl patching
Date: Mon, 25 Jun 2018 15:10:09 +0000
Message-ID: <42568.c399986271@nixpkgs.nixlore.dev>
In-Reply-To: <42568@nixpkgs.nixlore.dev>
References: <42568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42568#issuecomment-399986271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42568&attempt_id=c307a922-b217-46b1-a6b6-5b3886c6b1cc)

Attempted: udisks2

Partial log (click to expand)
```
checking for references to /build in /nix/store/qm2cn37sa1l6n58djd3a38x24dkvvhfr-udisks-2.7.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/9phyvn17a3k5ana8l10vg822jpxnnal2-udisks-2.7.6-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9phyvn17a3k5ana8l10vg822jpxnnal2-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/9phyvn17a3k5ana8l10vg822jpxnnal2-udisks-2.7.6-dev
checking for references to /build in /nix/store/9phyvn17a3k5ana8l10vg822jpxnnal2-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/f0wc5fwrdw6a9vfmjsxsxx446yr7q78z-udisks-2.7.6-devdoc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f0wc5fwrdw6a9vfmjsxsxx446yr7q78z-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/f0wc5fwrdw6a9vfmjsxsxx446yr7q78z-udisks-2.7.6-devdoc...
```
