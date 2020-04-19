From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: replace bazaar with breezy
Date: Sun, 19 Apr 2020 10:32:04 +0000
Message-ID: <85539.rc410873307@nixpkgs.nixlore.dev>
In-Reply-To: <85539.patch.6a13fe4ece2f@nixpkgs.nixlore.dev>
References: <85539@nixpkgs.nixlore.dev> <85539.patch.6a13fe4ece2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85539#discussion_r410873307
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -50,6 +50,7 @@ mapAliases ({
>    bar-xft = lemonbar-xft;  # added 2015-01-16
>    bashCompletion = bash-completion; # Added 2016-09-28
>    batti = throw "batti has been removed from nixpkgs, as it was unmaintained"; # added 2019-12-10
> +  bazaar = throw "bazaar has been deprecated by breezy."; # added 2020-04-19;

a superfluous semicolon at the end of the line
