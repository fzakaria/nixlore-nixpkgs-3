From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds vim-rooter plugin
Date: Tue, 20 Feb 2018 08:53:24 +0000
Message-ID: <35165.c366909084@nixpkgs.nixlore.dev>
In-Reply-To: <35165@nixpkgs.nixlore.dev>
References: <35165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35165#issuecomment-366909084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35165&attempt_id=98cefbe6-d28b-40fa-9472-2d529c6855e9)

Partial log (click to expand)
```
source root is vim-rooter-3509dfb
patching sources
configuring
building
installing
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/sf8zf3fax1frq77fx8ls26h1hncrb8cq-vimplugin-vim-rooter-2017-11-20
/nix/store/sf8zf3fax1frq77fx8ls26h1hncrb8cq-vimplugin-vim-rooter-2017-11-20/share/vim-plugins/vim-rooter/test/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/sf8zf3fax1frq77fx8ls26h1hncrb8cq-vimplugin-vim-rooter-2017-11-20
```
