From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix darwin build
Date: Sat, 10 Feb 2018 13:17:24 +0000
Message-ID: <33512.c364652575@nixpkgs.nixlore.dev>
In-Reply-To: <33512@nixpkgs.nixlore.dev>
References: <33512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33512#issuecomment-364652575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33512&attempt_id=881b95ad-1346-4ef8-af78-dd8ee7e54866)

Partial log (click to expand)
```
these paths will be fetched (0.14 MiB download, 0.88 MiB unpacked):
  /nix/store/4q9g91cxms75dxh27z3qk610s0v7axab-wordgrinder-0.7.1
  /nix/store/c3yin13j9gq4hc6sgcp84vbg06lghidg-lua5.2-filesystem-1.6.3
copying path '/nix/store/c3yin13j9gq4hc6sgcp84vbg06lghidg-lua5.2-filesystem-1.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4q9g91cxms75dxh27z3qk610s0v7axab-wordgrinder-0.7.1' from 'https://cache.nixos.org'...
/nix/store/4q9g91cxms75dxh27z3qk610s0v7axab-wordgrinder-0.7.1
```
