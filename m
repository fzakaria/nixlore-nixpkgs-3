From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add installed tests
Date: Mon, 01 Aug 2022 05:58:50 +0000
Message-ID: <34987.c1200744475@nixpkgs.nixlore.dev>
In-Reply-To: <34987@nixpkgs.nixlore.dev>
References: <34987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34987#issuecomment-1200744475
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I noticed that gtksourceview5 runs [meson test](https://github.com/NixOS/nixpkgs/blob/7b9be38c7250b22d829ab6effdee90d5e40c6e5c/pkgs/development/libraries/gtksourceview/5.x.nix#L85) in the checkPase. Would installed tests still be desired?
