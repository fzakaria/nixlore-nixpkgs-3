From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 2.9.1 -> 2.10.0
Date: Fri, 07 Sep 2018 01:45:24 +0000
Message-ID: <46256.c419294198@nixpkgs.nixlore.dev>
In-Reply-To: <46256@nixpkgs.nixlore.dev>
References: <46256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46256#issuecomment-419294198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46256&attempt_id=197e7bc3-f7d7-40ed-a3f6-ed776f5c464a)

Attempted: kubernetes-helm

Partial log (click to expand)
```
building '/nix/store/da7w4m4x2j9ddyr5k8bfl4s5wc07l72c-helm-v2.10.0-darwin-amd64.tar.gz.drv'...

trying https://kubernetes-helm.storage.googleapis.com/helm-v2.10.0-darwin-amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 9520k  100 9520k    0     0  10.1M      0 --:--:-- --:--:-- --:--:-- 10.1M
fixed-output derivation produced path '/nix/store/yj20cdhjr08nqryhh76vwhqjrr6a8lp6-helm-v2.10.0-darwin-amd64.tar.gz' with sha256 hash '1l8y9i8vhibhwbn5kn5qp722q4dcx464kymlzy2bkmhiqbxnnkkw' instead of the expected hash '1jzgy641hm3khj0bakfbr5wd5zl3s7w5jb622fjv2jxwmnv7dxiv'
copying path '/nix/store/b4cszwjhmcp8jrknfwa7xglg94a7wrra-kubectl-1.10.5' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/30bxz1wqn76z4sqf71nbh573zva77ayb-helm-2.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/30bxz1wqn76z4sqf71nbh573zva77ayb-helm-2.10.0.drv' failed
```
