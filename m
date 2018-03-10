From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 10 Mar 2018 09:58:10 +0000
Message-ID: <36739.c372018064@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-372018064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36739&attempt_id=9fd114af-0b2c-4372-be86-24ab27bcd5cc)

Partial log (click to expand)
```
copying path '/nix/store/737xw9r4d5g70j06b2ybjcchk6i09n28-subversion-1.9.7' from 'https://cache.nixos.org'...

trying https://github.com/kubernetes/kubernetes/commit/34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5232    0  5232    0     0  45103      0 --:--:-- --:--:-- --:--:-- 45103
fixed-output derivation produced path '/nix/store/wr4s7428ab2ghqknrm738y0d9gmbxvf8-34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch' with sha256 hash '1sd9qgc28zr6fkk0441f89bw8kq2kadys0qs7bgivy9cmcpw5x5p' instead of the expected hash '189jajilys5zd0x4asbp6by8y3jl5hfaifqqjiq1h2bv00v1qdym'
copying path '/nix/store/sja9gpkj05paj4j9gvxzx5vrnghfdaja-go-1.10' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/6x71xgbq3kwg4z41swx1q80dddfl7f4k-kubernetes-1.9.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6x71xgbq3kwg4z41swx1q80dddfl7f4k-kubernetes-1.9.1.drv' failed
```
