From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd: 2018-07-22 -> 2018-10-10
Date: Wed, 30 Jan 2019 18:09:37 +0000
Message-ID: <54953.rc252373964@nixpkgs.nixlore.dev>
In-Reply-To: <54953.patch.54cb062ac91f@nixpkgs.nixlore.dev>
References: <54953@nixpkgs.nixlore.dev> <54953.patch.54cb062ac91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54953#discussion_r252373964
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd/default.nix b/pkgs/tools/misc/usbmuxd/default.nix
> @@ -2,15 +2,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "usbmuxd";
> -  version = "2018-07-22";
> +  version = "2018-10-10";
>  
>    name = "${pname}-${version}";

```suggestion
```

This is done automatically now in `stdenv.mkDerivation`,
