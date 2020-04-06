From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Mon, 06 Apr 2020 05:30:53 +0000
Message-ID: <84261.c609573711@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-609573711
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and run successfully on NixOS. Looks good for me.

> It would be a good project for someone to add a package for that tileset, and a plugin interface for the cataclysm-dda package so that the tileset can be added in.

I personally tried to do so (https://github.com/mnacamura/nixpkgs-cdda-mods) but such a plugin interface is not necessary because [recent C:DDA allows users to put tilesets in their user directory](https://github.com/CleverRaven/Cataclysm-DDA/pull/35091) as well as mods and soundpacks.
