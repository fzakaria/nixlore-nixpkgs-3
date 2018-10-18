From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] range-v3: 0.3.7 -> 0.4.0
Date: Thu, 18 Oct 2018 22:07:12 +0000
Message-ID: <48685.c431180544@nixpkgs.nixlore.dev>
In-Reply-To: <48685@nixpkgs.nixlore.dev>
References: <48685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48685#issuecomment-431180544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48685&attempt_id=ff088883-20ee-4b1c-b9c6-8f63f6e311b2)

Attempted: tdesktop

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8yq7p1ics0z3s9zmcg09v5m8lymcd5b4-telegram-desktop-1.4.3
shrinking /nix/store/8yq7p1ics0z3s9zmcg09v5m8lymcd5b4-telegram-desktop-1.4.3/bin/telegram-desktop
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yq7p1ics0z3s9zmcg09v5m8lymcd5b4-telegram-desktop-1.4.3/bin
patching script interpreter paths in /nix/store/8yq7p1ics0z3s9zmcg09v5m8lymcd5b4-telegram-desktop-1.4.3
checking for references to /build in /nix/store/8yq7p1ics0z3s9zmcg09v5m8lymcd5b4-telegram-desktop-1.4.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/8yq7p1ics0z3s9zmcg09v5m8lymcd5b4-telegram-desktop-1.4.3
```
