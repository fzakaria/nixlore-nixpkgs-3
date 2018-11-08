From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Thu, 08 Nov 2018 11:35:02 +0000
Message-ID: <49814.c436964943@nixpkgs.nixlore.dev>
In-Reply-To: <49814@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#issuecomment-436964943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49814&attempt_id=eba08a6a-d038-44b9-985c-4e9fc503b0d1)

Attempted: gitea

Partial log (click to expand)
```
these paths will be fetched (19.92 MiB download, 99.66 MiB unpacked):
  /nix/store/7c7g2h30snvmw4a2wjspjgwal469x0k5-gitea-1.5.2-bin
  /nix/store/jcjcgvqznzm5lclckwswp1557fd64cna-gitea-1.5.2-data
  /nix/store/zma4ryc9awzsqgslnwxfczgl2b5xmc4v-git-2.19.1
copying path '/nix/store/jcjcgvqznzm5lclckwswp1557fd64cna-gitea-1.5.2-data' from 'https://cache.nixos.org'...
copying path '/nix/store/zma4ryc9awzsqgslnwxfczgl2b5xmc4v-git-2.19.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7c7g2h30snvmw4a2wjspjgwal469x0k5-gitea-1.5.2-bin' from 'https://cache.nixos.org'...
/nix/store/7c7g2h30snvmw4a2wjspjgwal469x0k5-gitea-1.5.2-bin
```
