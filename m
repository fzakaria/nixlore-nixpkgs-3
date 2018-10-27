From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.18 -> 4.19
Date: Sat, 27 Oct 2018 11:45:46 +0000
Message-ID: <49202.c433613545@nixpkgs.nixlore.dev>
In-Reply-To: <49202@nixpkgs.nixlore.dev>
References: <49202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49202#issuecomment-433613545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49202&attempt_id=91b658f8-26be-420a-bd29-019f226df0ac)

Attempted: iproute

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0/lib  /nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0/sbin
patching script interpreter paths in /nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0
checking for references to /build in /nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0...
moving /nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0/sbin/* to /nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/hsz7n6akmmifwqzwym4w3bajp4hy00g3-iproute2-4.19.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hsz7n6akmmifwqzwym4w3bajp4hy00g3-iproute2-4.19.0-dev
checking for references to /build in /nix/store/hsz7n6akmmifwqzwym4w3bajp4hy00g3-iproute2-4.19.0-dev...
/nix/store/x57xp8m1gz4qdx833i3yay5y7gi6rnnr-iproute2-4.19.0
```
