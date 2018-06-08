From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: 0.0.20180524 -> 0.0.20180531
Date: Fri, 08 Jun 2018 14:33:54 +0000
Message-ID: <41649.c395779935@nixpkgs.nixlore.dev>
In-Reply-To: <41649@nixpkgs.nixlore.dev>
References: <41649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41649#issuecomment-395779935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41649&attempt_id=312fe9c3-f7df-4825-bf4f-c20881313a2d)

Attempted: wireguard-tools

Partial log (click to expand)
```
building '/nix/store/z91vl2ky6n722lyk6zx8ry8qvzpidag2-source.drv'...

trying https://git.zx2c4.com/WireGuard/snapshot/WireGuard-0.0.20180531.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  263k    0  263k    0     0   341k      0 --:--:-- --:--:-- --:--:--  340k
unpacking source archive /build/WireGuard-0.0.20180531.tar.xz
fixed-output derivation produced path '/nix/store/1dcjqlhl9sgqrcdmrj802c7jqi8wcdi4-source' with sha256 hash '0944zxmpx2cs71nxl7rcyhpqlwplkzd7jsf1n66vflngw2sjxm03' instead of the expected hash '0g227wv20cm7fclbjzwlizs0gchxbpgms2fdnqd4jk0frjak0rgz'
cannot build derivation '/nix/store/2i8bpsl8j6w57dcqvnhlaqgd7ja1ys0y-wireguard-tools-0.0.20180531.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2i8bpsl8j6w57dcqvnhlaqgd7ja1ys0y-wireguard-tools-0.0.20180531.drv' failed
```
