From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix linux-4.8 patch sha
Date: Wed, 19 Apr 2017 19:37:49 +0000
Message-ID: <24969.c295406678@nixpkgs.nixlore.dev>
In-Reply-To: <24969@nixpkgs.nixlore.dev>
References: <24969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24969#issuecomment-295406678
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this as well:

```
trying https://git.archlinux.org/svntogit/community.git/plain/trunk/004-linux48.patch?h=packages/broadcom-wl-dkms&id=8c6d80fc77eb20cbb4fd0eca71fa8a03b9447c3f
output path ‘/nix/store/i8cnagilc4sh06vaw3bsj2lyyrpvs3ia-linux-4.8.patch’ has sha256 hash ‘1g1gazxx67kxyw242cli6bf62il7ikzmf0w6v14k44j6b4bihcax’ when ‘0b963540gaj06q6ynfg47z8k5y3k2503yahbwawclfq4cxhl472a’ was expected
cannot build derivation ‘/nix/store/3azw7nv7s0rhfml2wlimgy7idc8filw1-broadcom-sta-6.30.223.271-4.9.23.drv’: 1 dependencies couldn't be built
```
