From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: Cause ruby-cd to be wrapped so bundler will work
Date: Fri, 08 Jun 2018 23:04:01 +0000
Message-ID: <41566.c395915372@nixpkgs.nixlore.dev>
In-Reply-To: <41566@nixpkgs.nixlore.dev>
References: <41566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41566#issuecomment-395915372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41566&attempt_id=015f6a62-ce91-42ab-9f74-751f16d1ab74)

Attempted: gitaly

Partial log (click to expand)
```
Successfully installed github-linguist-5.3.3
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/yl87yp8zgg2lbki34ndf1xjbswmc7s9n-ruby2.4.4-github-linguist-5.3.3
/nix/store/yl87yp8zgg2lbki34ndf1xjbswmc7s9n-ruby2.4.4-github-linguist-5.3.3/lib/ruby/gems/2.4.0/gems/github-linguist-5.3.3/bin/git-linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/0xzzx8zlj1486mvjjf85z15g985wjwzx-ruby-2.4.4/bin/ruby"
/nix/store/yl87yp8zgg2lbki34ndf1xjbswmc7s9n-ruby2.4.4-github-linguist-5.3.3/lib/ruby/gems/2.4.0/gems/github-linguist-5.3.3/bin/linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/0xzzx8zlj1486mvjjf85z15g985wjwzx-ruby-2.4.4/bin/ruby"
cannot build derivation '/nix/store/zc705l1icyahqbig5vf8bpcv5g2g86j1-gitaly-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mzg1n7q512fdf3ddbpm9p36wiw1m0vcy-wrapped-ruby-gitaly-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wny148pvwhnhwb9iaaprw8wd8a5hfwz4-gitaly-0.100.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wny148pvwhnhwb9iaaprw8wd8a5hfwz4-gitaly-0.100.0.drv' failed
```
