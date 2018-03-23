From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 20:45:03 +0000
Message-ID: <37662.c375793218@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375793218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=892eeabe-45fb-4292-8138-427d8e788d68)

Attempted: handbrake, dvdbackup, gnome_mplayer

Partial log (click to expand)
```
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4yxdvprqnypfv2mrbqi5khk8jw3f4c16-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2zcp3pzdrbzrj568fzy2b0jy16j3zpny-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8xwvia6ca09bxh26gqisnrdrwipsf3pc-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bfa7i37d663h0mxicvprywzqg178ljql-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lf3yslia1qdysgl5zb14mjjx5wwxfda5-dvdauthor-0.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0r6551lyzx4ya5km55vggf437lyajvf6-gnome-mplayer-1.0.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bhcgp68wkkd3alg26nmhfbqv379b48ic-handbrake-1.0.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9wlzaqy3a9xbhfwnl37kw297k5hxp750-dvdbackup-0.4.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0r6551lyzx4ya5km55vggf437lyajvf6-gnome-mplayer-1.0.9.drv', '/nix/store/9wlzaqy3a9xbhfwnl37kw297k5hxp750-dvdbackup-0.4.2.drv', '/nix/store/bhcgp68wkkd3alg26nmhfbqv379b48ic-handbrake-1.0.7.drv' failed
```
