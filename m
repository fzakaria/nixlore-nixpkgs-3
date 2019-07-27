From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Sat, 27 Jul 2019 11:07:39 +0000
Message-ID: <64669.rc307962128@nixpkgs.nixlore.dev>
In-Reply-To: <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r307962128
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "biocore";
> +    rev = version;
> +    sha256 = "0zx5fbzyr8wdr0zwphp8hhcn1xz43s5lg2ag4py5sv0pv5l1jh76";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name="CMakeInstallPrefix.patch";

whitespace like for `sha256`
