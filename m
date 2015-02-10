From: "letac" <letac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [sourceforge down] netcat-0.7.1 sha256 differs from the real thing
Date: Tue, 10 Feb 2015 19:25:10 +0000
Message-ID: <6291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6291
X-GitHub-Login: letac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm using master git nixpkgs
part of nixos-rebuild output:   

```
output path `/nix/store/kjir2lgljin2i8i5j77pi9d3r9m6bsrk-netcat-0.7.1.tar.bz2' should have sha256 hash `1frjcdkhkpzk0f84hx6hmw5l0ynpmji8vcbaxg8h5k2svyxz0nmm', instead has `0b0l0lbmv7svj36b7j0l3yi74s8qg85bf04a95jivji3f51z96jc'
building path(s) `/nix/store/0d58a7hydv1a7xz51bn1s6kqc27yh6z7-usbutils-007.tar.xz'
cannot build derivation `/nix/store/38wzhjvmiam3zmvafzf1gvpkpmdx02ha-netcat-gnu-0.7.1.drv': 1 dependencies couldn't be built
building path(s) `/nix/store/fazbvaf4hwsk1y9v7pl89kwsa1v6vgp6-xterm-312.tgz'
cannot build derivation `/nix/store/i14hkv8ziyznsbgdwllh6r6xv0b56mb2-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/651k60aa4gd0vc4mcr1960rldir3dzcg-nixos-15.05.git.acbd272.drv': 1 dependencies couldn't be built
error: build of `/nix/store/651k60aa4gd0vc4mcr1960rldir3dzcg-nixos-15.05.git.acbd272.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6291
