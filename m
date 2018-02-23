From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: 1.10.0 -> 1.15.1
Date: Fri, 23 Feb 2018 04:01:05 +0000
Message-ID: <35341.c367903388@nixpkgs.nixlore.dev>
In-Reply-To: <35341@nixpkgs.nixlore.dev>
References: <35341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35341#issuecomment-367903388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35341&attempt_id=d3d9b091-7b2f-412f-b7fa-78a06f949b1f)

Partial log (click to expand)
```
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/cpcv3pb070kx92xgjknhp0az4zwbfdry-ruby2.4.3-timetrap-1.15.1
/nix/store/cpcv3pb070kx92xgjknhp0az4zwbfdry-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/dev_t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/cpcv3pb070kx92xgjknhp0az4zwbfdry-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/cpcv3pb070kx92xgjknhp0az4zwbfdry-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/timetrap: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/cpcv3pb070kx92xgjknhp0az4zwbfdry-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/completions/bash/timetrap-autocomplete.bash: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
building '/nix/store/17n1v9h6kfg4i2vnzxd35z3ksq57zlr6-timetrap-1.15.1.drv'...
created 23 symlinks in user environment
/nix/store/673b1pvjjin6xfv8np14dnhcba3g9s3k-timetrap-1.15.1
```
