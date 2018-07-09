From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.22.0 -> 0.23.3
Date: Mon, 09 Jul 2018 09:57:40 +0000
Message-ID: <43247.c403426059@nixpkgs.nixlore.dev>
In-Reply-To: <43247@nixpkgs.nixlore.dev>
References: <43247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43247#issuecomment-403426059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43247&attempt_id=73f451ed-74c7-4bb8-b0e0-1ef50fdf6013)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8cbfpvdq3nkylsrdkqpfh30nnm0fs1pd-ruby2.4.4-solargraph-0.23.3
patching script interpreter paths in /nix/store/8cbfpvdq3nkylsrdkqpfh30nnm0fs1pd-ruby2.4.4-solargraph-0.23.3
/nix/store/8cbfpvdq3nkylsrdkqpfh30nnm0fs1pd-ruby2.4.4-solargraph-0.23.3/lib/ruby/gems/2.4.0/gems/solargraph-0.23.3/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/f3svdpbdciz3c91nc8bj8qi0adc6p5zl-ruby-2.4.4/bin/ruby"
/nix/store/8cbfpvdq3nkylsrdkqpfh30nnm0fs1pd-ruby2.4.4-solargraph-0.23.3/lib/ruby/gems/2.4.0/gems/solargraph-0.23.3/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/f3svdpbdciz3c91nc8bj8qi0adc6p5zl-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/8cbfpvdq3nkylsrdkqpfh30nnm0fs1pd-ruby2.4.4-solargraph-0.23.3...
building '/nix/store/cykvi8xh0l7xcw44rdwcjiq89l55f955-solargraph-0.23.3.drv'...
created 83 symlinks in user environment
building '/nix/store/ksvnpcmazy3h6ga47592lw9lbrxs9k5j-solargraph-0.23.3.drv'...
/nix/store/7iw0ckv51wrcxkvpfs8vil74ccmr1yf8-solargraph-0.23.3
```
