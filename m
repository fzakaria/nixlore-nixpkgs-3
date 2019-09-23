From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Mon, 23 Sep 2019 08:36:07 +0000
Message-ID: <69150.c534007154@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-534007154
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. Dell Latitude 5490, Intel UHD Graphics 620. It works with GNOME but not with KDE (5.16). It previously worked fine, stopped working a few days ago when I switched from 19.03 to nixos-unstable. All people with this laptop experience the same issue. I was actually waiting for someone to come up with the issue since I thought it might be affecting only that precise laptop type. I've even tried to fallback to stable kernel (was using latest).

Metadata:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03pre193781.d484f2b7fc0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - channels(nh): `"unstable-19.09pre182429.98e3b90b6c8"`
 - channels(b1000101): `"unstable-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
