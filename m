From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Wed, 23 Sep 2026 19:14:35 +0000
Message-ID: <566279.rc4086298291@nixpkgs.nixlore.dev>
In-Reply-To: <566279.rc4086233654@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev> <566279.rc4086233654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#discussion_r4086298291
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923191435.r0gJzz_I4ZXU3VNBDBDAk4SzWPJuH4y0pC59CQ8SVKg@z>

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

Sure, I'll do that tomorrow thanks!
I might need to add it to the update script too then
