From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Spidermonkey 60 bump
Date: Wed, 16 Oct 2019 14:53:49 +0000
Message-ID: <71174.rc335527172@nixpkgs.nixlore.dev>
In-Reply-To: <71174.rc335503612@nixpkgs.nixlore.dev>
References: <71174@nixpkgs.nixlore.dev> <71174.rc335503612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71174#discussion_r335527172
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -344,6 +344,7 @@ mapAliases ({
>    speedtest_cli = speedtest-cli;  # added 2015-02-17
>    spice_gtk = spice-gtk; # added 2018-02-25
>    spice_protocol = spice-protocol; # added 2018-02-25
> +  spidermonkey_52 = throw "deprecrated 2019-10-16: use spidermonkey_60 instead";

Agreed.
