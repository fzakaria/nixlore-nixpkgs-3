From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 10 Mar 2018 09:58:30 +0000
Message-ID: <36739.c372018086@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-372018086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36739&attempt_id=bb6b5be9-7178-43f5-85e5-23ec315406e5)

Partial log (click to expand)
```
building '/nix/store/xh140jjkqmh0im93zy3w3l4qdvzzmdlj-34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch.drv'...
copying path '/nix/store/yszkd9kc56q5bxwj8x8cn4brnirbgrj5-go-bindata-20151023-a0ff256' from 'https://cache.nixos.org'...

trying https://github.com/kubernetes/kubernetes/commit/34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5232    0  5232    0     0   9600      0 --:--:-- --:--:-- --:--:--  9582
fixed-output derivation produced path '/nix/store/wr4s7428ab2ghqknrm738y0d9gmbxvf8-34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch' with sha256 hash '1sd9qgc28zr6fkk0441f89bw8kq2kadys0qs7bgivy9cmcpw5x5p' instead of the expected hash '189jajilys5zd0x4asbp6by8y3jl5hfaifqqjiq1h2bv00v1qdym'
cannot build derivation '/nix/store/flpb66cagjcqhxmpg0p6xykc6dh5ljfj-kubernetes-1.9.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/flpb66cagjcqhxmpg0p6xykc6dh5ljfj-kubernetes-1.9.1.drv' failed
```
