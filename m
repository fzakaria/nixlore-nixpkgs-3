From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] hobbes: 2020-03-10 -> 2020-05-19
Date: Wed, 20 May 2020 03:32:28 +0000
Message-ID: <88240.rc427721950@nixpkgs.nixlore.dev>
In-Reply-To: <88240.patch.81d9be3e8ea4@nixpkgs.nixlore.dev>
References: <88240@nixpkgs.nixlore.dev> <88240.patch.81d9be3e8ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88240#discussion_r427721950
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -171,7 +171,7 @@ in
>  
>    deadcode = callPackage ../development/tools/deadcode { };
>  
> -  hobbes = callPackage ../development/tools/hobbes { stdenv = gcc6Stdenv; }; # GCC 6 is latest currently supported. See https://git.io/JvK6M.

Very nice to see this hack go!
