From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] Get rid of 2 unneeded packages
Date: Fri, 06 Jul 2018 00:20:12 +0000
Message-ID: <43088.rc200522187@nixpkgs.nixlore.dev>
In-Reply-To: <43088.patch.2f523dd9a481@nixpkgs.nixlore.dev>
References: <43088@nixpkgs.nixlore.dev> <43088.patch.2f523dd9a481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43088#discussion_r200522187
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18590,8 +18590,6 @@ with pkgs;
>      flags = [ "python" "X11" ]; # only flag "X11" by now
>    });
>  
> -  xxd = callPackage ../tools/misc/xxd { };

Erm, what about tools/misc/xxd?
