From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnu-config: Update, allowing hacks to be removed
Date: Mon, 14 May 2018 15:36:07 +0000
Message-ID: <40505.c388861638@nixpkgs.nixlore.dev>
In-Reply-To: <40505@nixpkgs.nixlore.dev>
References: <40505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40505#issuecomment-388861638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40505&attempt_id=8a7492ca-bb72-4fcb-ac28-0beed279ac6e)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
copying path '/nix/store/0byiijfj8nzx4j2j13aisig7vinvfqgd-CF-osx-10.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/729lcb4xnwwj5agzc1a3azms5hwd66mq-llvm-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fzixki6zkmy20iphspkriknmvv0rfcg7-cctools-binutils-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/dd5fdvyd7w0lxj697grlwf525j9hglqy-cctools-binutils-darwin-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/jqn4674sg9lrnbsnw1fwlqw2m3kdac5v-clang-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5h6z160698dngd6z8ll9av5z64d0hyk2-clang-wrapper-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ac41mvv7gh14qshvxdsapg2l0l56dr4x-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/f8yap9i2dy8fyxid9gfikqg3xjvg6l4f-gnu-config-2016-12-31.drv'...
/nix/store/dd5fdvyd7w0lxj697grlwf525j9hglqy-cctools-binutils-darwin-wrapper
/nix/store/cm1c41jsimlaqibxfm3pclk20rggxjg2-gnu-config-2016-12-31
```
