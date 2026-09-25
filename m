From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Fri, 25 Sep 2026 09:33:06 +0000
Message-ID: <566279.rc4103141199@nixpkgs.nixlore.dev>
In-Reply-To: <566279.rc4086233654@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev> <566279.rc4086233654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#discussion_r4103141199
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925093306.gv_roXwBePS8Ud0-HngSSlpRRiQ1CA7RKGnry6tHLVM@z>

> diff --git a/pkgs/by-name/op/opengym/package.nix b/pkgs/by-name/op/opengym/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      inherit (finalAttrs) version;
> +
> +      __structuredAttrs = true;
> +
> +      src = fetchFromGitHub {
> +        owner = "hasaneyldrm";
> +        repo = "exercises-dataset";
> +        rev = "master";

Done. Confirmed it worked with the update script
