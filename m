From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semodule-utils: init at 2.7
Date: Fri, 07 Sep 2018 12:27:44 +0000
Message-ID: <46028.c419423919@nixpkgs.nixlore.dev>
In-Reply-To: <46028@nixpkgs.nixlore.dev>
References: <46028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46028#issuecomment-419423919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46028&attempt_id=d090179d-af1c-4504-bde6-4158d63b65ea)

Attempted: semodule-utils

Partial log (click to expand)
```
shrinking /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7/bin/semodule_expand
shrinking /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7/bin/semodule_link
shrinking /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7/bin/semodule_unpackage
shrinking /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7/bin/semodule_package
gzipping man pages under /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7/bin
patching script interpreter paths in /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7
checking for references to /build in /nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7...
/nix/store/3frf23lyzkh3p0xcldf9wdgszd67rmf3-semodule-utils-2.7
```
