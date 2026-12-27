From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flood-for-transmission: 1.0.1 -> 2.1.0
Date: Sun, 27 Dec 2026 22:23:41 +0000
Message-ID: <607556.rc5068786758@nixpkgs.nixlore.dev>
In-Reply-To: <607556.patch.e26126640e25@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev> <607556.patch.e26126640e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556#discussion_r5068786758
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227222341.FCar8fCrtMMl6Pry6X7O1aN7cNfBJxKmPe73lnRaSU8@z>

> diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
> @@ -8,23 +8,25 @@
>  
>  buildNpmPackage (finalAttrs: {
>    pname = "flood-for-transmission";
> -  version = "1.0.1";
> +  version = "2.1.0";

I see that you released 2.2.0 - could you add it to this PR? I tried it and it works, FWIW:

```suggestion
  version = "2.2.0";
```
