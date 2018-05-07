From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating dependencies of neovim
Date: Mon, 07 May 2018 04:21:32 +0000
Message-ID: <39696.c386953657@nixpkgs.nixlore.dev>
In-Reply-To: <39696@nixpkgs.nixlore.dev>
References: <39696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39696#issuecomment-386953657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39696&attempt_id=9cbcbda1-2fed-40bd-8731-6d5db4286586)

Attempted: neovim

Partial log (click to expand)
```
/nix/store/6pfl5g7dnyqcamqb16ahcr2vh0nvvd2d-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/generate_docs: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/6pfl5g7dnyqcamqb16ahcr2vh0nvvd2d-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/dump_api: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/6pfl5g7dnyqcamqb16ahcr2vh0nvvd2d-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/mp2j: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/6pfl5g7dnyqcamqb16ahcr2vh0nvvd2d-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/script/j2mp: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/6pfl5g7dnyqcamqb16ahcr2vh0nvvd2d-ruby2.4.4-neovim-0.7.0/lib/ruby/gems/2.4.0/gems/neovim-0.7.0/bin/neovim-ruby-host: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/6pfl5g7dnyqcamqb16ahcr2vh0nvvd2d-ruby2.4.4-neovim-0.7.0...
building '/nix/store/sif6l477v4fw8cdj97kj547ny79zh9xp-neovim-ruby-env.drv'...
created 16 symlinks in user environment
building '/nix/store/d0g1mpcgbcmvchf2jgfid5zllinw6x7z-neovim.drv'...
/nix/store/9dvnpmw6ji6xrk16kv8mf0j4nqgvj43g-neovim
```
