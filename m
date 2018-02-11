From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 11 Feb 2018 08:25:31 +0000
Message-ID: <23445.rc167424941@nixpkgs.nixlore.dev>
In-Reply-To: <23445.patch.6329b421693c@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev> <23445.patch.6329b421693c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#discussion_r167424941
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6484,6 +6484,23 @@ in {
>      };
>    };
>  
> +  peewee = buildPythonPackage rec {
> +    name = "peewee-2.8.8";

The `name` attribute is added by `buildPython*` and should therefore be removed.
