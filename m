From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: fix `config.allowAliases = false` evaluation
Date: Thu, 27 Sep 2018 16:18:59 +0000
Message-ID: <47427.c425154556@nixpkgs.nixlore.dev>
In-Reply-To: <47427@nixpkgs.nixlore.dev>
References: <47427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47427#issuecomment-425154556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47427&attempt_id=d661e0d3-83b0-4887-8e93-b25183929c2e)

Attempted: arc-theme

Partial log (click to expand)
```
these paths will be fetched (2.53 MiB download, 9.80 MiB unpacked):
  /nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715
  /nix/store/r64g3v76ki8nr79i4mffm4fdg5cv95kz-gnome-themes-extra-3.28
  /nix/store/w7jd8kzn6n612xw4vc2j62h7lp2a882m-gtk-engine-murrine-0.98.2
copying path '/nix/store/r64g3v76ki8nr79i4mffm4fdg5cv95kz-gnome-themes-extra-3.28' from 'https://cache.nixos.org'...
copying path '/nix/store/w7jd8kzn6n612xw4vc2j62h7lp2a882m-gtk-engine-murrine-0.98.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715' from 'https://cache.nixos.org'...
/nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715
```
