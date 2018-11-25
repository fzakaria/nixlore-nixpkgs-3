From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crack-attack: enable custom sounds
Date: Sun, 25 Nov 2018 16:32:17 +0000
Message-ID: <51031.c441453318@nixpkgs.nixlore.dev>
In-Reply-To: <51031@nixpkgs.nixlore.dev>
References: <51031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51031#issuecomment-441453318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51031&attempt_id=33a171b6-2521-489a-866d-ec712ff624e5)

Attempted: crack_attack

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14/man to /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14
shrinking /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14/bin/crack-attack
gzipping man pages under /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14/bin
patching script interpreter paths in /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14
checking for references to /build in /nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14...
cannot link '/nix/store/.links/1qahg2vjahwq4wsswdaljwh39am5ddgpcwjrrrk2sxg0mg9pi0y6' to '/nix/store/yvkcp6c9k4hgrpdipwp966bq5ll0ry9w-crack-attack-1.1.14/share/crack-attack/sign_x10.tga': No space left on device
```
