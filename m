From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpoison: init at 0.7
Date: Tue, 20 Feb 2018 13:22:52 +0000
Message-ID: <35109.c366975645@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109#issuecomment-366975645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35109&attempt_id=443666b4-f281-4dab-bcef-0218429a2210)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7
shrinking /nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7/bin/arpoison
gzipping man pages under /nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7/bin
patching script interpreter paths in /nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7
checking for references to /build in /nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7...
/nix/store/srq5sh0avpwq4ah3w68mp6ra2mw64sdw-arpoison-0.7
```
