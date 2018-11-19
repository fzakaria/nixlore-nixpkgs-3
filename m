From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Mon, 19 Nov 2018 17:42:18 +0000
Message-ID: <50747.c439979945@nixpkgs.nixlore.dev>
In-Reply-To: <50747@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#issuecomment-439979945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50747&attempt_id=7048d404-73a6-4e8d-a1f9-90fa01f02349)

Attempted: traverso

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zf00l2s680hv03jlnpk1h1jzld7z8hlh-traverso-0.49.5
shrinking /nix/store/zf00l2s680hv03jlnpk1h1jzld7z8hlh-traverso-0.49.5/bin/traverso
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zf00l2s680hv03jlnpk1h1jzld7z8hlh-traverso-0.49.5/bin
patching script interpreter paths in /nix/store/zf00l2s680hv03jlnpk1h1jzld7z8hlh-traverso-0.49.5
checking for references to /build in /nix/store/zf00l2s680hv03jlnpk1h1jzld7z8hlh-traverso-0.49.5...
postPatchMkspecs
/nix/store/zf00l2s680hv03jlnpk1h1jzld7z8hlh-traverso-0.49.5
```
