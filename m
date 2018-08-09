From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 12:34:49 +0000
Message-ID: <44739.c411741731@nixpkgs.nixlore.dev>
In-Reply-To: <44739@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#issuecomment-411741731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44739&attempt_id=65e41fe5-7bbd-4d0d-8953-3d00e6ee3ebd)

Attempted: jdupes, libbytesize, libndctl, pango, pmount, qt5.qtwebkit, texinfo, volume_key

Partial log (click to expand)
```
cannot build derivation '/nix/store/s0ri6sh3av7i0489k73ca7a269561b6d-qtsvg-5.11.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/awygk156d5c94c1pn5w4bqqc67l0b7gx-qtxmlpatterns-5.11.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yi6bfkm9lxg1yh1jcnvd3xka6ipl1a5a-qtdeclarative-5.11.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/0712hdfsmw2in37c6swlk87by46qq8mb-volume_key-0.3.11.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/9xjp17dklbgbvqhdw8rv331aycb5cqm0-qtmultimedia-5.11.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/v4bylpqpf7wfgrjbr121rd06l5icx5wz-qtsensors-5.11.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1p9lbmzfnyznq2isk37rx92kbq8q214k-qtwebchannel-5.11.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ibqkl6rbm1bk2q3094x4if0wgzv9a1v4-qtlocation-5.11.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yibjhxcv16kawrikw7mf02g18vlyxsx3-qtwebkit-5.212-alpha-01-26-2018.drv': 27 dependencies couldn't be built
error: build of '/nix/store/0712hdfsmw2in37c6swlk87by46qq8mb-volume_key-0.3.11.drv', '/nix/store/5lxwax823jv38cg35m7shv33yriyab52-libbytesize-1.3.drv', '/nix/store/b7pgpp65wkyzqj2x1xb0174qfz3qp2am-libndctl-61.2.drv', '/nix/store/i0lx4qbradcnmvw2f1nf8wfdwalf116b-pmount-0.9.23.drv', '/nix/store/icmlwkzfvdbr4yz9d8wgxfhvzrxsg765-jdupes-1.10.2.drv', '/nix/store/lqy9904k67wa25n47p4lqkx1zfq9k3bb-texinfo-6.5.drv', '/nix/store/v277g91wfgv2f78kp5i5walb556pip70-pango-1.42.1.drv', '/nix/store/yibjhxcv16kawrikw7mf02g18vlyxsx3-qtwebkit-5.212-alpha-01-26-2018.drv' failed
```
