From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.23.6 -> 0.25.1
Date: Mon, 27 Aug 2018 07:26:51 +0000
Message-ID: <45665.c416139468@nixpkgs.nixlore.dev>
In-Reply-To: <45665@nixpkgs.nixlore.dev>
References: <45665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45665#issuecomment-416139468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45665&attempt_id=ee41a961-4fe4-49df-8c0d-5524eaec5e34)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxmhwzs6h6imy8s7x45k142b6z87dr0g-ruby2.4.4-solargraph-0.25.1
patching script interpreter paths in /nix/store/sxmhwzs6h6imy8s7x45k142b6z87dr0g-ruby2.4.4-solargraph-0.25.1
/nix/store/sxmhwzs6h6imy8s7x45k142b6z87dr0g-ruby2.4.4-solargraph-0.25.1/lib/ruby/gems/2.4.0/gems/solargraph-0.25.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/q934zpp3g2mlbn84csq4w1nvhyrpxgb7-ruby-2.4.4/bin/ruby"
/nix/store/sxmhwzs6h6imy8s7x45k142b6z87dr0g-ruby2.4.4-solargraph-0.25.1/lib/ruby/gems/2.4.0/gems/solargraph-0.25.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/q934zpp3g2mlbn84csq4w1nvhyrpxgb7-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/sxmhwzs6h6imy8s7x45k142b6z87dr0g-ruby2.4.4-solargraph-0.25.1...
building '/nix/store/11kch0axxlp8gqb1dh1abc3169amwzc2-solargraph-0.25.1.drv'...
created 83 symlinks in user environment
building '/nix/store/2j4zbvh8jgx2ybm39cwlnh2iqllnb2fa-solargraph-0.25.1.drv'...
/nix/store/zml9bb705dfq2j493md86lqpcxsdm64r-solargraph-0.25.1
```
