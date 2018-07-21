From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidplayfp: 1.4.3 -> 1.4.4
Date: Sat, 21 Jul 2018 17:34:48 +0000
Message-ID: <43908.c406811744@nixpkgs.nixlore.dev>
In-Reply-To: <43908@nixpkgs.nixlore.dev>
References: <43908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43908#issuecomment-406811744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43908&attempt_id=1d9bc94f-7c2e-462a-860f-41a90d3898a1)

Attempted: sidplayfp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4
shrinking /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4/bin/sidplayfp
shrinking /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4/bin/stilview
gzipping man pages under /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4/bin
patching script interpreter paths in /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4
checking for references to /build in /nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4...
/nix/store/4fc6swyjh1fv4g10km8fvlrh6c617300-sidplayfp-1.4.4
```
