From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 07 Mar 2018 08:55:58 +0000
Message-ID: <36409.c371068696@nixpkgs.nixlore.dev>
In-Reply-To: <36409@nixpkgs.nixlore.dev>
References: <36409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36409#issuecomment-371068696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36409&attempt_id=9ef15b55-67c1-4208-bc0a-4e24b457e704)

Partial log (click to expand)
```
/nix/store/dddngp3yhzansy0igmjfrqa0nkpnqa57-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/samples/hello_gtk_builder.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/dddngp3yhzansy0igmjfrqa0nkpnqa57-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/samples/hello_noop.rb: interpreter directive changed from "/usr/bin/ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/dddngp3yhzansy0igmjfrqa0nkpnqa57-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/samples/hello_plural.rb: interpreter directive changed from "/usr/bin/ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/dddngp3yhzansy0igmjfrqa0nkpnqa57-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/samples/hello_tk.rb: interpreter directive changed from "/usr/bin/ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/dddngp3yhzansy0igmjfrqa0nkpnqa57-ruby2.4.3-gettext-3.2.2/lib/ruby/gems/2.4.0/gems/gettext-3.2.2/test/run-test.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
building '/nix/store/gnq5vj66sqxz9znfgcbhqlkgpbw5165n-r10k-2.4.3-gems.drv'...
created 60 symlinks in user environment
building '/nix/store/dmij3y9iqn7m2xrm2ph31rx9qj7kf6ih-r10k-2.4.3.drv'...
installing
/nix/store/grf8gghymd83d6i0hvf5x1qjwjaikaal-r10k-2.4.3
```
