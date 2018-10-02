From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Tue, 02 Oct 2018 20:22:19 +0000
Message-ID: <47678.c426416387@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-426416387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=c77bde35-b8fe-404a-9997-dbd3ecfad645)

Attempted: coreutils, darwin.hfs, darwin.xnu, krb5, patch

Partial log (click to expand)
```
cannot build derivation '/nix/store/ph8x3mcvh3m4mr9c2if8zb5v3vviw4hc-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/1z5g1ll0cx9dmi5f4xn9z4xfmh94ns7a-groff-1.22.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w28hpijiiz5qpj579way0nzargmp8ayc-hfs-osx-10.13.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yr6gpc7vjzl03s0lnzgv7fbnrk2c80rx-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kn2nvhm50wkvv0rwgdbp5rlf819l3lsz-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vggmja9f4j8hr30irra8m9lf1cdbz453-xnu-osx-10.13.3.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/2r78cs86yfhvrxl0y08v6jzm24pckjgk-cyrus-sasl-2.1.26.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gsild20q7w89626gvhj4bbyaj0an76v5-openldap-2.4.46.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bajl5c338drm7320l07r33v9fr2qlcbm-krb5-1.15.2.drv': 9 dependencies couldn't be built
error: build of '/nix/store/6yy6i76z598g0ffnrd65xvd911f4mj7r-coreutils-8.30.drv', '/nix/store/bajl5c338drm7320l07r33v9fr2qlcbm-krb5-1.15.2.drv', '/nix/store/kam7245pk2c9jr30mrdfj84jp06jwjnj-patch-2.7.6.drv', '/nix/store/vggmja9f4j8hr30irra8m9lf1cdbz453-xnu-osx-10.13.3.drv', '/nix/store/w28hpijiiz5qpj579way0nzargmp8ayc-hfs-osx-10.13.3.drv' failed
```
