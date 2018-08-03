From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.3 -> 1.8.1
Date: Fri, 03 Aug 2018 17:28:18 +0000
Message-ID: <44417.c410322485@nixpkgs.nixlore.dev>
In-Reply-To: <44417@nixpkgs.nixlore.dev>
References: <44417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44417#issuecomment-410322485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44417&attempt_id=4010491d-5903-4971-aee9-7aa8096c827a)

Attempted: apt-offline

Partial log (click to expand)
```
Successfully installed apt-offline-1.8.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1/lib  /nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1/bin
patching script interpreter paths in /nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1
checking for references to /build in /nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1...
wrapping `/nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1/bin/apt-offline'...
/nix/store/0n0df0fj9glfpqvy2xl4q3jvxnjn58i6-apt-offline-1.8.1
```
