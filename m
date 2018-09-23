From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.27.1 -> 0.28.1
Date: Sun, 23 Sep 2018 19:15:09 +0000
Message-ID: <47242.c423840408@nixpkgs.nixlore.dev>
In-Reply-To: <47242@nixpkgs.nixlore.dev>
References: <47242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47242#issuecomment-423840408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47242&attempt_id=96b50513-4ad4-48fd-8eed-d84ebe9cc02c)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/389n0zd6ra696m4c9a579gv0x1x0zhqg-ruby2.5.1-solargraph-0.28.1
patching script interpreter paths in /nix/store/389n0zd6ra696m4c9a579gv0x1x0zhqg-ruby2.5.1-solargraph-0.28.1
/nix/store/389n0zd6ra696m4c9a579gv0x1x0zhqg-ruby2.5.1-solargraph-0.28.1/lib/ruby/gems/2.5.0/gems/solargraph-0.28.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/42lf7caji1bykgrzmf22a58sqyb9knjj-ruby-2.5.1/bin/ruby"
/nix/store/389n0zd6ra696m4c9a579gv0x1x0zhqg-ruby2.5.1-solargraph-0.28.1/lib/ruby/gems/2.5.0/gems/solargraph-0.28.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/42lf7caji1bykgrzmf22a58sqyb9knjj-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/389n0zd6ra696m4c9a579gv0x1x0zhqg-ruby2.5.1-solargraph-0.28.1...
building '/nix/store/qfx4x9r3w307psmm87wsv39fz9q2xwp4-solargraph-0.28.1.drv'...
created 83 symlinks in user environment
building '/nix/store/qjhms4z7wzbb4pg2z82v6y1qign96grw-solargraph-0.28.1.drv'...
/nix/store/70gjn06sy1l8s8xqag67y854ajm3ps1h-solargraph-0.28.1
```
