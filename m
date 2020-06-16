From: "fabianpage" <fabianpage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Zettlr
Date: Tue, 16 Jun 2020 08:28:33 +0000
Message-ID: <81516.c644616885@nixpkgs.nixlore.dev>
In-Reply-To: <81516@nixpkgs.nixlore.dev>
References: <81516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81516#issuecomment-644616885
X-GitHub-Login: fabianpage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I'm also interested in running zettlr in NixOs.
> The mentioned error occurs also in my setup (nixos-unstable, plasma-desktop) with @msteen 's package and also when using the zettlr appimage via appimage-run. I tried manually exporting the necessary environment variables as proposed in the [fix](https://github.com/NixOS/nixpkgs/issues/72282) l-d-s linked, but without success. Also using wrapGAppsHooks as described in the [manual](https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks) didn't fix the issue.
> 
> In the end I used the zettlr AppImage as the source and copied the package definition from [joplin](https://github.com/NixOS/nixpkgs/blob/2e87260fafdd3d18aa1719246fd704b35e55b0f2/pkgs/applications/misc/joplin-desktop/default.nix#L16). With this approach the manual exporting, like it is done in the joplin package, works and it is possible to open folders in zettlr.
> 
> The package draft can be found [here](https://gist.github.com/maj0e/afca71b435bb1febc1953a1fe6fa3ab6). Maybe someone with more experience could find out why wrapGAppsHook didn't work with the rpm approach (even when using dontWrap as described in the manual for other wrapped packages).

This one is running nicely on my machine. But you are right it would be nice to find out what's wrong with wrapGAppsHook.
