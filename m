From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: add update instructions
Date: Mon, 12 Mar 2018 10:34:22 +0000
Message-ID: <36855.c372263340@nixpkgs.nixlore.dev>
In-Reply-To: <36855@nixpkgs.nixlore.dev>
References: <36855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36855#issuecomment-372263340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36855&attempt_id=677b76b4-3244-4c39-acfd-07e42e89b4f7)

Attempted: travis

Partial log (click to expand)
```
  Bin dir: /nix/store/f380xa5b2l1hqpnk755z1vy6raafb663-ruby2.4.3-travis-1.8.8/lib/ruby/gems/2.4.0/bin
  Gem home: /nix/store/f380xa5b2l1hqpnk755z1vy6raafb663-ruby2.4.3-travis-1.8.8/lib/ruby/gems/2.4.0
Successfully installed travis-1.8.8
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/f380xa5b2l1hqpnk755z1vy6raafb663-ruby2.4.3-travis-1.8.8
/nix/store/f380xa5b2l1hqpnk755z1vy6raafb663-ruby2.4.3-travis-1.8.8/lib/ruby/gems/2.4.0/gems/travis-1.8.8/bin/travis: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
building '/nix/store/z353qvdr2j8ls0hm4f3abl97r5jajpi1-travis-1.8.8.drv'...
created 63 symlinks in user environment
/nix/store/zn0gy60yk7wyfa0x10ws4j0j6j0p751x-travis-1.8.8
```
