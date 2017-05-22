From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackline: 2016-11-17 -> 2017-03-30
Date: Mon, 22 May 2017 22:52:33 +0000
Message-ID: <25991.rc117863157@nixpkgs.nixlore.dev>
In-Reply-To: <25991.patch.13266f69915f@nixpkgs.nixlore.dev>
References: <25991@nixpkgs.nixlore.dev> <25991.patch.13266f69915f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25991#discussion_r117863157
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jackline/default.nix b/pkgs/applications/networking/instant-messengers/jackline/default.nix
> @@ -3,17 +3,17 @@
> [...]
> -    rev    = "cab34acab004023911997ec9aee8b00a976af7e4";
> -    sha256 = "0h7wdsic4v6ys130w61zvxm5s2vc7y574hn7zby12rq88lhhrjh7";
> +    rev    = "0a1e4ea23245633fe23edf09b2309659a1bc3649";
> +    sha256 = "1wnmwsp3a5nh3qs4h9grrdsvv0i3p419cfmhrrql3lj2x3ngdw82";
>    };
>  
> -  patches = [ ./uchar.patch ];
> +  #  patches = [ ./uchar.patch ];

Simply removing that line should be fine, right? :)
