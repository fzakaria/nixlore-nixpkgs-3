From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ihatemoney: init at 4.1 plus module and test
Date: Tue, 17 Sep 2019 16:10:12 +0000
Message-ID: <68973.rc325258202@nixpkgs.nixlore.dev>
In-Reply-To: <68973.patch.32d2266d0df1@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev> <68973.patch.32d2266d0df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973#discussion_r325258202
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +   ];
> +
> +   passthru.tests = {
> +      inherit (nixosTests) ihatemoney;
> +   };
> +   meta = {
> +      homepage = "https://ihatemoney.org";
> +      description = "A simple shared budget manager web application";

web application so it probably does not belong in `python-packages.nix`
