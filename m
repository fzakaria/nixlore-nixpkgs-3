From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix darwin build
Date: Sat, 10 Feb 2018 13:17:29 +0000
Message-ID: <33512.c364652589@nixpkgs.nixlore.dev>
In-Reply-To: <33512@nixpkgs.nixlore.dev>
References: <33512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33512#issuecomment-364652589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33512&attempt_id=5a92e228-fa31-4145-8556-d3b39099ca25)

Partial log (click to expand)
```
these paths will be fetched (0.16 MiB download, 0.93 MiB unpacked):
  /nix/store/37bmg5ljhfwa27nq7iirj3fzfp020yyp-wordgrinder-0.7.1
  /nix/store/4lk634yiwp9hz641wh6c6ynp3rzn8a91-lua5.2-filesystem-1.6.3
copying path '/nix/store/4lk634yiwp9hz641wh6c6ynp3rzn8a91-lua5.2-filesystem-1.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/37bmg5ljhfwa27nq7iirj3fzfp020yyp-wordgrinder-0.7.1' from 'https://cache.nixos.org'...
/nix/store/37bmg5ljhfwa27nq7iirj3fzfp020yyp-wordgrinder-0.7.1
```
