From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 0.12.2 -> 0.12.3
Date: Sun, 11 Nov 2018 00:31:12 +0000
Message-ID: <50196.c437633181@nixpkgs.nixlore.dev>
In-Reply-To: <50196@nixpkgs.nixlore.dev>
References: <50196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50196#issuecomment-437633181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50196&attempt_id=0d3d5c30-77be-46a7-bb50-5107e0e1b87e)

Attempted: appstream-qt, meteo

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5/bin/com.gitlab.bitseater.meteo
shrinking RPATHs of ELF executables and libraries in /nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5
shrinking /nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5/bin/.com.gitlab.bitseater.meteo-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5/bin
patching script interpreter paths in /nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5
checking for references to /build in /nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5...
/nix/store/py4vqnqa9fvfy3khhy8cq5wkwkrqjxka-appstream-qt-0.12.3
/nix/store/2g0x99r3x3g57r9k9z4m8xygh6asj4nf-meteo-0.8.5
```
