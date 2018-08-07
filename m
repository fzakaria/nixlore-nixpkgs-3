From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: init at 1.1.0
Date: Tue, 07 Aug 2018 19:39:24 +0000
Message-ID: <44614.c411176851@nixpkgs.nixlore.dev>
In-Reply-To: <44614@nixpkgs.nixlore.dev>
References: <44614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44614#issuecomment-411176851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44614&attempt_id=5456da8b-5822-4a52-8aa0-7d6c9f65f0b5)

Attempted: ccemux

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/id8yyr4rj2llxj0iw89a0kasvi21kfv6-ccemux-1.1.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/id8yyr4rj2llxj0iw89a0kasvi21kfv6-ccemux-1.1.0/bin
patching script interpreter paths in /nix/store/id8yyr4rj2llxj0iw89a0kasvi21kfv6-ccemux-1.1.0
checking for references to /build in /nix/store/id8yyr4rj2llxj0iw89a0kasvi21kfv6-ccemux-1.1.0...
/nix/store/id8yyr4rj2llxj0iw89a0kasvi21kfv6-ccemux-1.1.0
```
