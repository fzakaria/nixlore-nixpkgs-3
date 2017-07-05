From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 05 Jul 2017 23:58:05 +0000
Message-ID: <25600.rc125785108@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc125752440@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc125752440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r125785108
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15910,6 +15910,8 @@ with pkgs;
>  
>    thinkingRock = callPackage ../applications/misc/thinking-rock { };
>  
> +  nylas-mail = callPackage ../applications/networking/mailreaders/nylas-mail { };

Whoops. Thanks.

One other thing, this is my first time creating a [module](https://github.com/johnramsden/nixpkgs/blob/c38207983a04c3a6a17ce77e854ce2ffde207283/nixos/modules/programs/nylas-mail.nix) for a package - someone might want to look it over to make sure everything looks alright.
