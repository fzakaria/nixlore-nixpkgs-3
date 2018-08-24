From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.3.2 -> 3.3.3
Date: Fri, 24 Aug 2018 07:01:16 +0000
Message-ID: <45551.c415670599@nixpkgs.nixlore.dev>
In-Reply-To: <45551@nixpkgs.nixlore.dev>
References: <45551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45551#issuecomment-415670599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45551&attempt_id=aa8aa82e-0f60-4b37-9f85-5cd0d0f3d11c)

Attempted: opensubdiv

Partial log (click to expand)
```
shrinking /nix/store/1dyl4lv8djn5a0qvjj6v3b48mygm50gs-opensubdiv-3.3.3/lib/libosdCPU.so.3.3.3
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/1dyl4lv8djn5a0qvjj6v3b48mygm50gs-opensubdiv-3.3.3/lib  /nix/store/1dyl4lv8djn5a0qvjj6v3b48mygm50gs-opensubdiv-3.3.3/bin
patching script interpreter paths in /nix/store/1dyl4lv8djn5a0qvjj6v3b48mygm50gs-opensubdiv-3.3.3
checking for references to /build in /nix/store/1dyl4lv8djn5a0qvjj6v3b48mygm50gs-opensubdiv-3.3.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/5dsbwz0q1gynb2br7mjivphzxznayz4w-opensubdiv-3.3.3-dev
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5dsbwz0q1gynb2br7mjivphzxznayz4w-opensubdiv-3.3.3-dev
checking for references to /build in /nix/store/5dsbwz0q1gynb2br7mjivphzxznayz4w-opensubdiv-3.3.3-dev...
/nix/store/1dyl4lv8djn5a0qvjj6v3b48mygm50gs-opensubdiv-3.3.3
```
