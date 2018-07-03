From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] Attempt to fix ARG_MAX issue in Haskell
Date: Tue, 03 Jul 2018 18:32:17 +0000
Message-ID: <42928.c402252663@nixpkgs.nixlore.dev>
In-Reply-To: <42928@nixpkgs.nixlore.dev>
References: <42928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42928#issuecomment-402252663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42928&attempt_id=37cf541d-dd3b-4baa-8a0a-ee6f06795cf2)

Attempted: haskellPackages.stack

Partial log (click to expand)
```
copying path '/nix/store/lr72p6aya55yl01kcbpx5q6nxv0l79pl-zip-archive-0.3.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/f9z3zcyb33krrnj6ilwqhgl7da5si2m3-hpack-0.28.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jn9z4q6zw7ffbwppmh92xsdqzlk44bml-mustache-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i3qkgl33m24l7wkz2s37mca177vq172w-store-0.4.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2yy8nn5ndfmjga045cxqlcw6jv01pcv5-http-api-data-0.3.7.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lv3al86jy84k252jsdx4w8c7zxg8p69x-persistent-2.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cf5g5qlzp8nzqlhn9szfn7pawhay3jjx-persistent-sqlite-2.8.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/j2vxia14h2aa73vbhnn87ckhq06zncpw-persistent-template-2.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1jbcv1zjvhafrsmiyngw5asvb8icgyx9-stack-1.7.1' from 'https://cache.nixos.org'...
/nix/store/1jbcv1zjvhafrsmiyngw5asvb8icgyx9-stack-1.7.1
```
