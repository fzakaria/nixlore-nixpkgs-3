From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vulkan-loader` doesn't build and breaks nixos-19.03pre155110.60ae563293e
Date: Sat, 13 Oct 2018 16:17:14 +0000
Message-ID: <48311.c429554357@nixpkgs.nixlore.dev>
In-Reply-To: <48311@nixpkgs.nixlore.dev>
References: <48311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48311#issuecomment-429554357
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-reverted in 45351e6916ac56a04b633b445e5f42a357d0437e, both packages are now on 1.1.85:

```
$ nix-build . -A vulkan-headers -A vulkan-loader
/nix/store/82b2k5ij7y6pibibb5gjgmn760bj30lp-vulkan-headers-1.1.85
/nix/store/s1vm5zzqgbmbi7idhl3znyw2gv9yk0nb-vulkan-loader-1.1.85
```
