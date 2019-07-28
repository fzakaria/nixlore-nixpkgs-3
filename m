From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Sun, 28 Jul 2019 10:28:03 +0000
Message-ID: <64321.rc307995112@nixpkgs.nixlore.dev>
In-Reply-To: <64321.r267499515@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.r267499515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r307995112
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cnvkit/default.nix b/pkgs/applications/science/biology/cnvkit/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pandas
> +    matplotlib
> +    reportlab
> +    pyfaidx
> +    pysam
> +    future
> +    pillow
> +    cnvR

How is this supposed to work? The cli is likely going to work because cnvR gets wrapped, but the library won't be able to find cnvR.
