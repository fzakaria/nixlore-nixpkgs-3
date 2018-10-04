From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] gollum, jekyll (security backports)
Date: Thu, 04 Oct 2018 19:36:34 +0000
Message-ID: <47884.c427143296@nixpkgs.nixlore.dev>
In-Reply-To: <47884@nixpkgs.nixlore.dev>
References: <47884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47884#issuecomment-427143296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47884&attempt_id=cd69f796-a355-4e90-a657-78f7f416d575)

Attempted: gollum, jekyll

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/4zsqy0xkf87n8dp3xg7ilnnhgw1x65cj-ruby2.5.1-gollum-4.1.4/lib/ruby/gems/2.5.0/gems/gollum-4.1.4/contrib/sysv-debian/init.d/gollum: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/4zsqy0xkf87n8dp3xg7ilnnhgw1x65cj-ruby2.5.1-gollum-4.1.4/lib/ruby/gems/2.5.0/gems/gollum-4.1.4/bin/gollum: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/mci094h7wl3iwj2qcrhm86nf94j4dcgw-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/4zsqy0xkf87n8dp3xg7ilnnhgw1x65cj-ruby2.5.1-gollum-4.1.4...
building '/nix/store/5vyhr528g7x0dihwd4xn8m2b3vch6psl-gollum-4.1.4-gems.drv'...
created 103 symlinks in user environment
building '/nix/store/cfdnpwhz69bqw6861z6nxxpz6rg84hdb-gollum-4.1.4.drv'...
installing
/nix/store/l0xydyxqbay2r0ln8qh8iaf71d0ic9k5-gollum-4.1.4
/nix/store/mk8w2jv43b5dnihk7bsalnsjj1hfg8g3-jekyll-3.8.4
```
