From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utmps: init at 0.0.1.3
Date: Fri, 21 Sep 2018 09:40:27 +0000
Message-ID: <47100.rc219440691@nixpkgs.nixlore.dev>
In-Reply-To: <47100.patch.69b2c0dcf1c7@nixpkgs.nixlore.dev>
References: <47100@nixpkgs.nixlore.dev> <47100.patch.69b2c0dcf1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47100#discussion_r219440691
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12075,6 +12075,7 @@ with pkgs;
>      s6-rc = callPackage ../tools/system/s6-rc { };
>  
>      nsss = callPackage ../development/libraries/nsss { };
> +    utmps = callPackage ../development/libraries/utmps { };

I also added all of these to the toplevel, e.g `nsss = skawarePackages.nsss;`.
