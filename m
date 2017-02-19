From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaposix: init at 33.4.0
Date: Sun, 19 Feb 2017 14:46:18 +0000
Message-ID: <22974.c280923614@nixpkgs.nixlore.dev>
In-Reply-To: <22974@nixpkgs.nixlore.dev>
References: <22974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22974#issuecomment-280923614
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I didn't add myself as maintainer as I don't generally work with Lua. I feel I don't have the expertise to troubleshoot if something complicated happens.
In fact, after the pull request and continuing with #20842, I ran into [issues with this package](https://gist.github.com/Unode/780ea94c2415097cc3d8da5dc4276e1b) that I haven't been able to fix.

It would be best if someone with some more Lua experience takes over maintenance.

My goal is simply to make Lmod available. I don't mind being maintainer of that one.

Regarding `hydraPlatforms` vs `platforms` I noticed it but I don't know the difference so I kept consistency. I also noticed that some packages seem to be defined twice. For instance `luafilesystem` exists both in `pkgs/top-level/lua-packages.nix` and `pkgs/development/interpreters/lua-5/filesystem.nix`
