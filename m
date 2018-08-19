From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puppet-lint: init at 2.3.6
Date: Sun, 19 Aug 2018 09:54:15 +0000
Message-ID: <44977.c414116638@nixpkgs.nixlore.dev>
In-Reply-To: <44977@nixpkgs.nixlore.dev>
References: <44977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44977#issuecomment-414116638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44977&attempt_id=904eed62-b406-4843-a864-81722bae04f5)

Attempted: puppet-lint

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/20nsb9kddy5f8i8ahpyxfn19zvkslvd7-ruby2.4.4-puppet-lint-2.3.6
patching script interpreter paths in /nix/store/20nsb9kddy5f8i8ahpyxfn19zvkslvd7-ruby2.4.4-puppet-lint-2.3.6
/nix/store/20nsb9kddy5f8i8ahpyxfn19zvkslvd7-ruby2.4.4-puppet-lint-2.3.6/lib/ruby/gems/2.4.0/gems/puppet-lint-2.3.6/bin/puppet-lint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/glfkbcb6y2dnb31lr549y8fsvrg3vis0-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/20nsb9kddy5f8i8ahpyxfn19zvkslvd7-ruby2.4.4-puppet-lint-2.3.6...
building '/nix/store/3vln3vnsxkg1ldp6cjprx2bn2b5h0c03-puppet-lint-2.3.6.drv'...
created 9 symlinks in user environment
building '/nix/store/d2p3w4y1v3srdl8ll4894k2891hpn4dv-puppet-lint-2.3.6.drv'...
/nix/store/z558zd5n3cazkyzb7kpys2rpf0395dsp-puppet-lint-2.3.6
```
