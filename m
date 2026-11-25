From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Wed, 25 Nov 2026 21:57:16 +0000
Message-ID: <580618.rc4701344708@nixpkgs.nixlore.dev>
In-Reply-To: <580618.rc4420188019@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev> <580618.rc4420188019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#discussion_r4701344708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125215716.fu0j55aYZDZVtLvQJ8LGmxDeKtwEj_TpDnwYbFgOhiU@z>

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -1,11 +1,11 @@
>  {
> -  buildGoModule,
> +  buildGo127Module,

So... now it complains that: `AWS-LC FIPS module version too old: installed FIPS version 3 < minimum supported 4.`

There is no (released) FIPS version 4.
