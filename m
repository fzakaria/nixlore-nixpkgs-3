From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: init at 0.21.1
Date: Sat, 26 May 2018 14:14:03 +0000
Message-ID: <41089.c392264220@nixpkgs.nixlore.dev>
In-Reply-To: <41089@nixpkgs.nixlore.dev>
References: <41089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41089#issuecomment-392264220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41089&attempt_id=e45177d5-887a-4071-82ad-3f6c8fbe67ee)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/asxnz0imkpsf11kg9qvkxchv5sjgvyq9-ruby2.4.4-solargraph-0.21.1
patching script interpreter paths in /nix/store/asxnz0imkpsf11kg9qvkxchv5sjgvyq9-ruby2.4.4-solargraph-0.21.1
/nix/store/asxnz0imkpsf11kg9qvkxchv5sjgvyq9-ruby2.4.4-solargraph-0.21.1/lib/ruby/gems/2.4.0/gems/solargraph-0.21.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/asxnz0imkpsf11kg9qvkxchv5sjgvyq9-ruby2.4.4-solargraph-0.21.1/lib/ruby/gems/2.4.0/gems/solargraph-0.21.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/asxnz0imkpsf11kg9qvkxchv5sjgvyq9-ruby2.4.4-solargraph-0.21.1...
building '/nix/store/pwnkq3a2cbn2w2f7gf34ii175k8nbrqq-solargraph-0.21.1.drv'...
created 79 symlinks in user environment
building '/nix/store/yjqnvm2s58ih26agkwhk7fqpqlf96yjr-solargraph-0.21.1.drv'...
/nix/store/pzffzlkfxzsvd65n5vq40vs2bly5kh7n-solargraph-0.21.1
```
