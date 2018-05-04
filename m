From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcat: 99.9.10 -> 99.9.11
Date: Fri, 04 May 2018 17:59:04 +0000
Message-ID: <39980.c386685409@nixpkgs.nixlore.dev>
In-Reply-To: <39980@nixpkgs.nixlore.dev>
References: <39980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39980#issuecomment-386685409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39980&attempt_id=8f3ead43-664c-4d5f-bc3c-3a5353657582)

Attempted: lolcat

Partial log (click to expand)
```
Successfully installed lolcat-99.9.11
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yc5aj5nmi7n0xarxxy459vnhxz4lqlh6-ruby2.4.3-lolcat-99.9.11
patching script interpreter paths in /nix/store/yc5aj5nmi7n0xarxxy459vnhxz4lqlh6-ruby2.4.3-lolcat-99.9.11
/nix/store/yc5aj5nmi7n0xarxxy459vnhxz4lqlh6-ruby2.4.3-lolcat-99.9.11/lib/ruby/gems/2.4.0/gems/lolcat-99.9.11/bin/lolcat: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/pn3pnk8y02vq3011vyr635pkapb35gsy-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/yc5aj5nmi7n0xarxxy459vnhxz4lqlh6-ruby2.4.3-lolcat-99.9.11...
building '/nix/store/m11spkw45hjk8vyp3nc61wkpmk73idpk-lolcat-99.9.11.drv'...
created 19 symlinks in user environment
/nix/store/b5zrfbcf9z7my06lcdc0kx7alfnkq2x5-lolcat-99.9.11
```
