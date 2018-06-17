From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Sun, 17 Jun 2018 01:19:42 +0000
Message-ID: <41901.c397848148@nixpkgs.nixlore.dev>
In-Reply-To: <41901@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#issuecomment-397848148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41901&attempt_id=311af23c-24a1-4c8d-b84f-418f84e7af1b)

Attempted: sqlint

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zl3mm0vagq57bylz02rspl0yssymf327-ruby2.4.4-sqlint-0.1.7
patching script interpreter paths in /nix/store/zl3mm0vagq57bylz02rspl0yssymf327-ruby2.4.4-sqlint-0.1.7
/nix/store/zl3mm0vagq57bylz02rspl0yssymf327-ruby2.4.4-sqlint-0.1.7/lib/ruby/gems/2.4.0/gems/sqlint-0.1.7/bin/sqlint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x6xs3dnvfa7739x3ij04f83fjzb3d587-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/zl3mm0vagq57bylz02rspl0yssymf327-ruby2.4.4-sqlint-0.1.7...
building '/nix/store/sjmkh7m0d3mrl8z6p5h68sbs94y25crg-sqlint-0.1.7.drv'...
created 17 symlinks in user environment
building '/nix/store/jgn9nl0n6ax9mzcbs9c39g4kqxbjjrnc-sqlint-0.1.7.drv'...
/nix/store/1p63l4nwnh1bkgpx5awjz3nak33f35xb-sqlint-0.1.7
```
