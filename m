From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Tue, 27 Nov 2018 16:32:55 +0000
Message-ID: <48519.c442125108@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-442125108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=dbbfd690-cd5e-465b-a2f5-391dd9d94353)

Attempted: fwupd, libxmlb

Partial log (click to expand)
```
A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/yfa1daxgjag8bfi0sb9fv61ajiy49rch-libxmlb-0.1.5.drv' failed with exit code 1
building '/nix/store/sapbdikllbidvdpf92gya995qb4i3ih2-fwupd-1.2.1.tar.xz.drv'...

trying https://people.freedesktop.org/~hughsient/releases/fwupd-1.2.1.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1287k  100 1287k    0     0   959k      0  0:00:01  0:00:01 --:--:--  959k
cannot build derivation '/nix/store/2qr1p6ygh3zl42idjzbjnzmdsrvm5gp6-fwupd-1.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2qr1p6ygh3zl42idjzbjnzmdsrvm5gp6-fwupd-1.2.1.drv', '/nix/store/yfa1daxgjag8bfi0sb9fv61ajiy49rch-libxmlb-0.1.5.drv' failed
```
