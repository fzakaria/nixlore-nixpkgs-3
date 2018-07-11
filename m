From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 19:46:51 +0000
Message-ID: <41908.c404288505@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-404288505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=c9143de0-e454-4b5b-a8c1-bf35903bc0bb)

Attempted: skopeo

Partial log (click to expand)
```
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
find: '/nix/store/zj5zprla0rnd540wcshksla59wdjirzg-skopeo-0.1.30': No such file or directory
/nix/store/l1jb1wfn1kv956rshb3jr80hw8rg2nkz-skopeo-0.1.30-bin
```
