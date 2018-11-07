From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Wed, 07 Nov 2018 08:09:52 +0000
Message-ID: <49815.c436538929@nixpkgs.nixlore.dev>
In-Reply-To: <49815@nixpkgs.nixlore.dev>
References: <49815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815#issuecomment-436538929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49815&attempt_id=f41e9312-92b7-4b7c-9218-c4f8b0d7f0b9)

Attempted: gocode, gocode-gomod, vimPlugins.vim-go

Partial log (click to expand)
```
  /nix/store/dycgvqypzwg0dzbl07ji39m3n9kcvl28-motion-4.1.1
  /nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin
copying path '/nix/store/1l6xa9angm47jsi0ipaap8yzqsm9dp2d-gocode-gomod-unstable-2018-10-16-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/191afq418k7k9z1a1gwyp2chzs2wmd9z-ffmpeg-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dycgvqypzwg0dzbl07ji39m3n9kcvl28-motion-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1jikdhdi3aaippcnsbd4s4f1n6wx53jm-vimplugin-vim-go-2018-10-23' from 'https://cache.nixos.org'...
/nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin
/nix/store/1l6xa9angm47jsi0ipaap8yzqsm9dp2d-gocode-gomod-unstable-2018-10-16-bin
/nix/store/1jikdhdi3aaippcnsbd4s4f1n6wx53jm-vimplugin-vim-go-2018-10-23
```
