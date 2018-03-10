From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 10 Mar 2018 09:57:48 +0000
Message-ID: <36739.c372018047@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-372018047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36739&attempt_id=e9c7419e-453d-43b6-87dd-0d460e9db7ef)

Partial log (click to expand)
```
building '/nix/store/qgn5d1iazgrarz0zwxkp9i9apkv1l27c-34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch.drv'...
copying path '/nix/store/y9njha162f4gp4vb26ldjb8m5a4ywmap-go-bindata-20151023-a0ff256' from 'https://cache.nixos.org'...

trying https://github.com/kubernetes/kubernetes/commit/34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5232    0  5232    0     0  29897      0 --:--:-- --:--:-- --:--:-- 29897
output path '/nix/store/51ji2x0akig7dc2v6llqmjk36xrfv99m-34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch' has sha256 hash '1sd9qgc28zr6fkk0441f89bw8kq2kadys0qs7bgivy9cmcpw5x5p' when '189jajilys5zd0x4asbp6by8y3jl5hfaifqqjiq1h2bv00v1qdym' was expected
cannot build derivation '/nix/store/hxkagg62rahf6a40grhac6d314k2cjy6-kubernetes-1.9.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hxkagg62rahf6a40grhac6d314k2cjy6-kubernetes-1.9.1.drv' failed
```
