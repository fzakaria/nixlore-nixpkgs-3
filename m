From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero: 10.0.10 -> 11.0.1
Date: Thu, 31 Dec 2026 17:03:04 +0000
Message-ID: <609202.rc5111114531@nixpkgs.nixlore.dev>
In-Reply-To: <609202.rc5098003553@nixpkgs.nixlore.dev>
References: <609202@nixpkgs.nixlore.dev> <609202.rc5098003553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609202#discussion_r5111114531
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231170304.XgvKZF_3nxMJp-OgoysNXbTQHjjOwy9h64h1S0iGhlM@z>

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -32,30 +33,30 @@
> [...]
>    oneCrl = fetchurl {
>      # https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0 is probably mutable
> -    url = "https://web.archive.org/web/20261107133341/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
> +    url = "https://web.archive.org/web/20261222103533/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
>      name = "firefox-onecrl";
> -    hash = "sha256-dcYd2cPIGHZKqDBYOQra8i866wh4Owl17k7WYoDKbM4=";
> +    hash = "sha256-EBV2EqLrW5UtPkgitQnJU+0RGaIFMlENItwX9L3oCp8=";
>    };

I opted to skip the onecrl download altogether, see the commit message for the reasoning.
