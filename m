From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: add update instructions
Date: Mon, 12 Mar 2018 10:34:33 +0000
Message-ID: <36855.c372263389@nixpkgs.nixlore.dev>
In-Reply-To: <36855@nixpkgs.nixlore.dev>
References: <36855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36855#issuecomment-372263389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36855&attempt_id=ba217f60-c784-4977-92e2-fc49d2665a50)

Attempted: travis

Partial log (click to expand)
```
Successfully installed travis-1.8.8
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yqxbh82dwqa8xh4vsya1q8mdb5z812lx-ruby2.4.3-travis-1.8.8
patching script interpreter paths in /nix/store/yqxbh82dwqa8xh4vsya1q8mdb5z812lx-ruby2.4.3-travis-1.8.8
/nix/store/yqxbh82dwqa8xh4vsya1q8mdb5z812lx-ruby2.4.3-travis-1.8.8/lib/ruby/gems/2.4.0/gems/travis-1.8.8/bin/travis: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/yqxbh82dwqa8xh4vsya1q8mdb5z812lx-ruby2.4.3-travis-1.8.8...
building '/nix/store/1plk8avz858zzf6g7gqbz5ma2xsi8aaq-travis-1.8.8.drv'...
created 63 symlinks in user environment
/nix/store/sa26ps91sv65m9fgjslfiw509cg1rmrl-travis-1.8.8
```
