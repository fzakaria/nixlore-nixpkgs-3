From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ruby: 2.3.6 -> 2.3.7, 2.4.3 -> 2.4.4, 2.5.0 -> 2.5.1
Date: Thu, 03 May 2018 17:06:18 +0000
Message-ID: <39928.c386366503@nixpkgs.nixlore.dev>
In-Reply-To: <39928@nixpkgs.nixlore.dev>
References: <39928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39928#issuecomment-386366503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39928&attempt_id=6f703ead-be7d-4a42-8612-eed1a74692d7)

Attempted: ruby_2_3, ruby_2_4, ruby_2_5

Partial log (click to expand)
```
shrinking /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1/lib/ruby/2.5.0/x86_64-linux/strscan.so
shrinking /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1/lib/ruby/2.5.0/x86_64-linux/zlib.so
gzipping man pages under /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1/lib  /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1/bin
patching script interpreter paths in /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1
checking for references to /build in /nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1...
/nix/store/zafjdc6b6g4bxsdxbgamz75yyhwpgkqr-ruby-2.3.7
/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4
/nix/store/9w30mcrv361zpzqqjlp1ac3cfgcvz5qx-ruby-2.5.1
```
