From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.51 -> 2.0.52
Date: Wed, 06 Jun 2018 14:21:55 +0000
Message-ID: <41582.c395086375@nixpkgs.nixlore.dev>
In-Reply-To: <41582@nixpkgs.nixlore.dev>
References: <41582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41582#issuecomment-395086375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41582&attempt_id=f0639670-c7f0-4044-b987-13cb8fa6af1b)

Attempted: anki

Partial log (click to expand)
```
                                                   &
runtime/JSTypeInfo.h:73:52: note: remove constant to silence this warning
        unsigned isFinal() const { return m_flags2 && (IsJSFinalObject >> 8); }
                                                  ~^~~~~~~~~~~~~~~~~~~~~~~~~
1 warning generated.
building of '/nix/store/1b45fm62y59kwyxx6q62r1xd45m4y12x-qt-4.8.7.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/jxndl7rwa1fy84wz52n2mv33rdswxy3j-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8izvg2fw0rkb4zchdwvs3dd3hav2bxh0-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/74rmy9ppy25yng9wcv1ql7akm52f8cf8-anki-2.0.52.drv': 2 dependencies couldn't be built
error: build of '/nix/store/74rmy9ppy25yng9wcv1ql7akm52f8cf8-anki-2.0.52.drv' failed
```
