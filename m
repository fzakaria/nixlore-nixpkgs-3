From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Tue, 13 Nov 2018 20:24:33 +0000
Message-ID: <50323.c438423495@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-438423495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50323&attempt_id=6167fa1e-4ef2-484e-b516-98038ff42698)

Attempted: cmake

Partial log (click to expand)
```
cannot build derivation '/nix/store/a1x4lyy63m2cli86w14kmrdi4rkn8mv2-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/vpwinnpnkvja99gcnc933dz70hgyxrqv-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/a67wph067lb2vjphhlk70v4b0210vkfm-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/vzqvj33z84fq2va84sgx5kr7qmfhj405-linux-pam-1.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0kqkmaja6aa75vf16gsdfnvv5kj0vqrq-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/zhyq10n8lav4955n1q4qxq9axh9zqxwr-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7skcr05xb68jfamcq6s8xy62mhc6412y-e2fsprogs-1.44.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h0qazb06wz1bjfsyc2xr9wv11l87xmxw-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/dqv1pwsbzh21bip96px6ax4wc4qdqhfx-cmake-3.12.1.drv': 11 dependencies couldn't be built
error: build of '/nix/store/dqv1pwsbzh21bip96px6ax4wc4qdqhfx-cmake-3.12.1.drv' failed
```
