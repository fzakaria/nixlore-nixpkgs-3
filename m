From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 25 Apr 2026 16:46:59 +0000
Message-ID: <513364.rc3142263615@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3142225952@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3142225952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3142263615
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425164659.x_u7zawzRupA1X2c1RVCbxelVhKme0c97ZGtvUAgvZs@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,117 @@
> +# SPDX-FileCopyrightText: 2026 wucke13
> +#
> +# SPDX-License-Identifier: Apache-2.0

I see it's being used only in a few files in the whole nixpkgs so ideally yes but if you prefer you can keep it

edit: if you decide to keep it it should be changed to MIT
