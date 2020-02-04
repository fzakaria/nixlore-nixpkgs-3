From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Tue, 04 Feb 2020 07:58:16 +0000
Message-ID: <75868.c581786286@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-581786286
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using home manager. First I tried to use just `nix-env -i blender`, then I added it to systemPackages in declarative NixOS configuration and had the same error in both cases. This was all on desktop where I'm also using kernel 5.4.13 (`kernelPackages = pkgs.linuxPackages_5_4`). On a laptop with just intel graphics (and with default kernel) it works fine (I tried nix-env -i only). I need to run 5.4 kernel on desktop because of graphic card driver but I can try to update kernel on laptop to confirm it still works there. Other than that  those machines are sharing most of the configuration.
