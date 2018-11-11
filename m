From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Sun, 11 Nov 2018 00:38:45 +0000
Message-ID: <50068.c437633583@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-437633583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=98eefb6e-3296-496a-ae4d-637a5835bc31)

Attempted: wireshark

The following builds were skipped because they don't evaluate on x86_64-darwin: openshot-qt, konsole

Partial log (click to expand)
```
cannot build derivation '/nix/store/b2k57qs8ky5j6la3y9wwjj5i0a1q3j0g-gst-plugins-base-1.14.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ik8r86vv6jqiy47i6y6l9p1d2n1irxim-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0wgf1pb8q09z4jvfrblay8lg82kzmnai-qtmacextras-5.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y7zbviy0f8ha06lyfq7bgqbp8sad69z1-qtsvg-5.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y5avm7g0h0jads0hakkxb0sp8djhvmqx-qttools-5.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qr6g7rp3cwbb6qmggzqksf4937hiil72-qtxmlpatterns-5.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pkskdw17rv80dfrvrvhk30yqr2a9kj88-qtdeclarative-5.9.3.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/vgs87qgl2yvhgysdv5n97lzcz98gg1ii-qtmultimedia-5.9.3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/mm9zki2lyjwdcg4xdirybn1ryx0xagzc-wireshark-qt-2.6.4.drv': 27 dependencies couldn't be built
error: build of '/nix/store/mm9zki2lyjwdcg4xdirybn1ryx0xagzc-wireshark-qt-2.6.4.drv' failed
```
