From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.5.1 -> 0.5.2
Date: Wed, 08 Aug 2018 10:15:50 +0000
Message-ID: <44701.c411357512@nixpkgs.nixlore.dev>
In-Reply-To: <44701@nixpkgs.nixlore.dev>
References: <44701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44701#issuecomment-411357512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44701&attempt_id=31899be1-f8ee-4a05-8ec3-52ce1fc3272f)

Attempted: qsynth

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mimxqpp2kw7jp7d4awx5ldxpkygpgbab-qsynth-0.5.2
shrinking /nix/store/mimxqpp2kw7jp7d4awx5ldxpkygpgbab-qsynth-0.5.2/bin/qsynth
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mimxqpp2kw7jp7d4awx5ldxpkygpgbab-qsynth-0.5.2/bin
patching script interpreter paths in /nix/store/mimxqpp2kw7jp7d4awx5ldxpkygpgbab-qsynth-0.5.2
checking for references to /build in /nix/store/mimxqpp2kw7jp7d4awx5ldxpkygpgbab-qsynth-0.5.2...
postPatchMkspecs
/nix/store/mimxqpp2kw7jp7d4awx5ldxpkygpgbab-qsynth-0.5.2
```
