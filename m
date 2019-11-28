From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 19:40:52 +0000
Message-ID: <74242.rc351913489@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc350745356@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc350745356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351913489
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -365,7 +365,6 @@ mapAliases ({
>    speedtest_cli = speedtest-cli;  # added 2015-02-17
>    spice_gtk = spice-gtk; # added 2018-02-25
>    spice_protocol = spice-protocol; # added 2018-02-25
> -  spidermonkey_52 = throw "spidermonkey_52 has been removed. Please use spidermonkey_60 instead."; # added 2019-10-16

55 isn't an ESR, afaik? Wouldn't that be worse, then?
