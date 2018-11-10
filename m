From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebglplugin: init at 5.11
Date: Sat, 10 Nov 2018 21:16:39 +0000
Message-ID: <50207.c437621917@nixpkgs.nixlore.dev>
In-Reply-To: <50207@nixpkgs.nixlore.dev>
References: <50207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50207#issuecomment-437621917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50207&attempt_id=ce877d64-f812-494f-b069-616729a74846)

Attempted: qt5.qtwebglplugin

Partial log (click to expand)
```
checking for references to /build in /nix/store/4kbc2qayqrsd1mf3a7ak1zgb6r6l12rh-qtwebglplugin-5.11.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/7srqp44cwwmwq7d2z1916dja4786a7g8-qtwebglplugin-5.11.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7srqp44cwwmwq7d2z1916dja4786a7g8-qtwebglplugin-5.11.1-dev/lib
patching script interpreter paths in /nix/store/7srqp44cwwmwq7d2z1916dja4786a7g8-qtwebglplugin-5.11.1-dev
checking for references to /build in /nix/store/7srqp44cwwmwq7d2z1916dja4786a7g8-qtwebglplugin-5.11.1-dev...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/4kbc2qayqrsd1mf3a7ak1zgb6r6l12rh-qtwebglplugin-5.11.1
```
