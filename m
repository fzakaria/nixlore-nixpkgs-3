From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 2.9.0 -> 2.9.1
Date: Thu, 14 Jun 2018 12:13:26 +0000
Message-ID: <42002.c397272514@nixpkgs.nixlore.dev>
In-Reply-To: <42002@nixpkgs.nixlore.dev>
References: <42002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42002#issuecomment-397272514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42002&attempt_id=c6a20bcc-d11b-4bec-b792-0c5da75aeaef)

Attempted: kubernetes-helm

Partial log (click to expand)
```
copying path '/nix/store/c0k1jwy379s0r4sip1jbv7pnp2dl17fj-kubectl-1.10.4' from 'https://cache.nixos.org'...
building '/nix/store/sw0fahcz727j11k0ylrraw7qjm3nbi61-helm-v2.9.1-darwin-amd64.tar.gz.drv'...

trying https://kubernetes-helm.storage.googleapis.com/helm-v2.9.1-darwin-amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 9472k  100 9472k    0     0  5173k      0  0:00:01  0:00:01 --:--:-- 5170k
fixed-output derivation produced path '/nix/store/c6if9yyahcai2fm5qs25cjfqi6hvzyk9-helm-v2.9.1-darwin-amd64.tar.gz' with sha256 hash '1jzgy641hm3khj0bakfbr5wd5zl3s7w5jb622fjv2jxwmnv7dxiv' instead of the expected hash '0smwhj4pmd4k7csz82akbkrkb0j2jxnmb33ifhkqw7n33jhl3aqp'
cannot build derivation '/nix/store/a175r84jkks8bx8x6mfamld949jzzm6f-helm-2.9.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a175r84jkks8bx8x6mfamld949jzzm6f-helm-2.9.1.drv' failed
```
