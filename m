From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ruby: 2.3.6 -> 2.3.7, 2.4.3 -> 2.4.4, 2.5.0 -> 2.5.1
Date: Fri, 04 May 2018 20:31:43 +0000
Message-ID: <39928.c386726590@nixpkgs.nixlore.dev>
In-Reply-To: <39928@nixpkgs.nixlore.dev>
References: <39928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39928#issuecomment-386726590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39928&attempt_id=ff7f6f38-0afe-4934-81a8-fc21c1536915)

Attempted: ruby_2_3, ruby_2_4, ruby_2_5

Partial log (click to expand)
```
shrinking /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/lib/libruby.so.2.4.4
shrinking /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby
gzipping man pages under /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/lib  /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin
patching script interpreter paths in /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4
checking for references to /build in /nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4...
/nix/store/zafjdc6b6g4bxsdxbgamz75yyhwpgkqr-ruby-2.3.7
/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4
/nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1
```
