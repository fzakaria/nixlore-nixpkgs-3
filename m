From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:53:15 +0000
Message-ID: <606534.rc5035745448@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.36963db9f818@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.36963db9f818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035745448
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolibdatachannel/default.nix b/pkgs/development/python-modules/aiolibdatachannel/default.nix
> @@ -65,16 +59,20 @@ buildPythonPackage {
> [...]
>  
>    meta = {
>      description = "asyncio-friendly Python wrapper for libdatachannel (WebRTC Data Channels)";
> -    homepage = "https://github.com/music-assistant/aiolibdatachannel/tree/feat/certpem-testdrive";
> +    homepage = "https://github.com/social-home-io/aiolibdatachannel";
>      license = lib.licenses.mpl20;
> -    inherit (music-assistant.meta) maintainers;
> +    maintainers = with lib.maintainers; [ SuperSandro2000 ];

since you were already the maintainer on the custom fork I kept this, lmk if that's not OK.
