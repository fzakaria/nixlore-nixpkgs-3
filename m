From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 07 Mar 2018 08:55:59 +0000
Message-ID: <36409.c371068700@nixpkgs.nixlore.dev>
In-Reply-To: <36409@nixpkgs.nixlore.dev>
References: <36409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36409#issuecomment-371068700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36409&attempt_id=94a7f32f-3cfd-466d-8ced-2daad7e5aa59)

Partial log (click to expand)
```
/nix/store/4by0hikb427df5c6kjxy2fpapri35mfi-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/bin/rmsgmerge: interpreter directive changed from " /usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/4by0hikb427df5c6kjxy2fpapri35mfi-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/bin/rmsginit: interpreter directive changed from " /usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/4by0hikb427df5c6kjxy2fpapri35mfi-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/bin/rmsgfmt: interpreter directive changed from " /usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/4by0hikb427df5c6kjxy2fpapri35mfi-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/bin/rmsgcat: interpreter directive changed from " /usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/4by0hikb427df5c6kjxy2fpapri35mfi-ruby2.4.3-gettext-3.2.2...
building '/nix/store/f969kqd60y76wqkhw7g35lwzr5vhiqpr-r10k-2.4.3-gems.drv'...
created 60 symlinks in user environment
building '/nix/store/bxnm5d45k8znq5xf3mz0k5d6i98j9qpg-r10k-2.4.3.drv'...
installing
/nix/store/xc078lfgj59i4lzzkd9n6clm089yn8xj-r10k-2.4.3
```
