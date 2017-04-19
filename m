From: "dimatomp" <dimatomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix linux-4.8 patch sha
Date: Wed, 19 Apr 2017 08:07:20 +0000
Message-ID: <24969.c295153008@nixpkgs.nixlore.dev>
In-Reply-To: <24969@nixpkgs.nixlore.dev>
References: <24969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24969#issuecomment-295153008
X-GitHub-Login: dimatomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-17.03:
```
trying https://git.archlinux.org/svntogit/community.git/plain/trunk/004-linux48.patch?h=packages/broadcom-wl-dkms&id=8c6d80fc77eb20cbb4fd0eca71fa8a03b9447c3f
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1835  100  1835    0     0   9411      0 --:--:-- --:--:-- --:--:--  9458
output path ‘/nix/store/i8cnagilc4sh06vaw3bsj2lyyrpvs3ia-linux-4.8.patch’ has sha256 hash ‘1g1gazxx67kxyw242cli6bf62il7ikzmf0w6v14k44j6b4bihcax’ when ‘0b963540gaj06q6ynfg47z8k5y3k2503yahbwawclfq4cxhl472a’ was expected
```
Meanwhile, `nix-prefetch-url` gives correct hash from the file.
Looks like there is some lack of knowledge on my side, I apologize for the previous silly comment.
