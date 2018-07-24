From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: init at 6.1.4
Date: Tue, 24 Jul 2018 21:05:38 +0000
Message-ID: <44048.c407552046@nixpkgs.nixlore.dev>
In-Reply-To: <44048@nixpkgs.nixlore.dev>
References: <44048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44048#issuecomment-407552046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44048&attempt_id=f0d47f8c-41b4-4b07-bfb5-09a04934efcc)

Attempted: dbxml

Partial log (click to expand)
```
 /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/install -c -m 644 'include/dbxml/XmlTransaction.hpp' '/nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4/include/dbxml/XmlTransaction.hpp'
 /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/install -c -m 644 'include/dbxml/XmlUpdateContext.hpp' '/nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4/include/dbxml/XmlUpdateContext.hpp'
 /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/install -c -m 644 'include/dbxml/XmlValue.hpp' '/nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4/include/dbxml/XmlValue.hpp'
test -z "" || /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/mkdir -p ""
make[1]: Leaving directory '/private/tmp/nix-build-dbxml-6.1.4.drv-0/dbxml-6.1.4/dbxml'
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4/lib  /nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4/bin
patching script interpreter paths in /nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4
/nix/store/2plfj7hxfxia631axn79adgkflykg7yp-dbxml-6.1.4
```
