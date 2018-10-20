From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sat, 20 Oct 2018 00:04:20 +0000
Message-ID: <46020.c431530743@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431530743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled this on recent master, and hit the extraUtils error:
```
output '/nix/store/9h118rrgi24q9206jzd42g1nblq28541-extra-utils' is not allowed to refer to the following paths:
       /nix/store/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4
cannot build derivation '/nix/store/va7bgqr5ky0gybwngv3mf0hxcbp61awr-udev-rules.drv': 1 dependencies couldn't be built

```
