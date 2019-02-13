From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: autogenerate some more packages
Date: Wed, 13 Feb 2019 07:54:32 +0000
Message-ID: <55680.rc256278612@nixpkgs.nixlore.dev>
In-Reply-To: <55680.patch.0cb3ee3bdeb3@nixpkgs.nixlore.dev>
References: <55680@nixpkgs.nixlore.dev> <55680.patch.0cb3ee3bdeb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55680#discussion_r256278612
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -326,6 +366,76 @@ lua-term = buildLuarocksPackage {
> [...]
> +
> +   src =  fetchgit ( removeAttrs (builtins.fromJSON ''{
> +  "url": "git://github.com/LuaDist/luabitop.git",
> +  "rev": "81bb23b0e737805442033535de8e6d204d0e5381",
> +  "date": "2013-02-18T16:36:42+01:00",
> +  "sha256": "0lsc556hlkddjbmcdbg7wc2g55bfy743p8ywdzl8x7kk847r043q",
> +  "fetchSubmodules": true
> +}

I wonder if there is an easy way to improve generated formatting here — this point is a large «wait what» when reading.
