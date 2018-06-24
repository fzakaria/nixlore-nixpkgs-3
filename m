From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.4.0 -> 1.5.0
Date: Sun, 24 Jun 2018 19:37:00 +0000
Message-ID: <42500.c399781726@nixpkgs.nixlore.dev>
In-Reply-To: <42500@nixpkgs.nixlore.dev>
References: <42500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42500#issuecomment-399781726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42500&attempt_id=48ddc5bf-ab06-4201-a775-41aa10921abe)

Attempted: hcloud

Partial log (click to expand)
```
t6301-for-each-ref-errors.sh ....................... ok
t6302-for-each-ref-filter.sh ....................... ok
t6500-gc.sh ........................................ ok
t6501-freshen-objects.sh ........................... ok
t7001-mv.sh ........................................ ok
building of '/nix/store/f9v8bp2qmb2r9qa5815q11qvyjf4bl8p-git-2.18.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/whbgk0pc329cjjd3hz8fri5xa69yrcim-go-1.10.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/af3mqm1l528w7b1a1wbsfbkvl3cfhfa4-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rfg0bp2pglxa8j1px08z5h9mw6281rsm-hcloud-1.5.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rfg0bp2pglxa8j1px08z5h9mw6281rsm-hcloud-1.5.0.drv' failed
```
