From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Sat, 08 Sep 2018 09:14:59 +0000
Message-ID: <45666.c419625945@nixpkgs.nixlore.dev>
In-Reply-To: <45666@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#issuecomment-419625945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45666&attempt_id=e2c3a8b9-6dd7-4506-9ce7-b7f5ac57aacc)

Attempted: pdftag

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4/bin/pdftag
shrinking RPATHs of ELF executables and libraries in /nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4
shrinking /nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4/bin/.pdftag-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4/bin
patching script interpreter paths in /nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4
checking for references to /build in /nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4...
/nix/store/zncj3p1jhh64lnzy6am0zy63xpd0k7zi-pdftag-1.0.4
```
