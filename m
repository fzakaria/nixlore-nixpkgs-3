From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Thu, 27 Jun 2019 13:24:00 +0000
Message-ID: <63821.rc298174568@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r298174568
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -515,7 +515,7 @@
>        sddm = 175;
>        tss = 176;
>        #memcached = 177; # unused, removed 2018-01-03
> -      #ntp = 179; # unused
> +      ntp = 179;

Is this necessary? Can't the module use DynamicUsers?
