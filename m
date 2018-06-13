From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Riemann-tools: 0.2.6 -> 0.2.13
Date: Wed, 13 Jun 2018 16:54:09 +0000
Message-ID: <41927.c397009601@nixpkgs.nixlore.dev>
In-Reply-To: <41927@nixpkgs.nixlore.dev>
References: <41927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41927#issuecomment-397009601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41927&attempt_id=d2705892-2d4a-4a57-bde3-1c918d672e70)

Attempted: riemann-tools

Partial log (click to expand)
```
/nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13/lib/ruby/gems/2.4.0/gems/riemann-tools-0.2.13/bin/riemann-portcheck: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
/nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13/lib/ruby/gems/2.4.0/gems/riemann-tools-0.2.13/bin/riemann-bench: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
/nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13/lib/ruby/gems/2.4.0/gems/riemann-tools-0.2.13/bin/riemann-kvminstance: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
/nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13/lib/ruby/gems/2.4.0/gems/riemann-tools-0.2.13/bin/riemann-dir-space: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
/nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13/lib/ruby/gems/2.4.0/gems/riemann-tools-0.2.13/bin/riemann-apache-status: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
/nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13/lib/ruby/gems/2.4.0/gems/riemann-tools-0.2.13/bin/riemann-proc: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/fcddc97zff7mhdqm4ypdjz30v89zkb1y-ruby2.4.4-riemann-tools-0.2.13...
building '/nix/store/dh3d4w3a0ha8a5f24xhp0nkwapzafy4l-riemann-tools-0.2.6.drv'...
created 45 symlinks in user environment
/nix/store/3npd5irzdhjrh9r7gc0cbmqklrk59rih-riemann-tools-0.2.6
```
