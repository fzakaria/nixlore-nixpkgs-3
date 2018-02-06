From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: 0.9.2 -> 0.9.3
Date: Tue, 06 Feb 2018 15:16:04 +0000
Message-ID: <34670.c363453384@nixpkgs.nixlore.dev>
In-Reply-To: <34670@nixpkgs.nixlore.dev>
References: <34670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34670#issuecomment-363453384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34670&attempt_id=0f963abd-892a-4317-acf2-9f8a561a2014)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbpylrlprdh8g92ij9qsdnxhrjw86b51-antimony-0.9.3
shrinking /nix/store/pbpylrlprdh8g92ij9qsdnxhrjw86b51-antimony-0.9.3/bin/antimony
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbpylrlprdh8g92ij9qsdnxhrjw86b51-antimony-0.9.3/bin
patching script interpreter paths in /nix/store/pbpylrlprdh8g92ij9qsdnxhrjw86b51-antimony-0.9.3
checking for references to /build in /nix/store/pbpylrlprdh8g92ij9qsdnxhrjw86b51-antimony-0.9.3...
postPatchMkspecs
/nix/store/pbpylrlprdh8g92ij9qsdnxhrjw86b51-antimony-0.9.3
```
