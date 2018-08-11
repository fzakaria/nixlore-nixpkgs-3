From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sat, 11 Aug 2018 18:37:19 +0000
Message-ID: <44911.rc209434461@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r209434461
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csptr/default.nix b/pkgs/development/libraries/csptr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ cmake ];
> +
> +  meta = {
> +    homepage = "https://github.com/Snaipe/libcsptr";
> +    description = "This project is an attempt to bring smart pointer constructs to the (GNU) C programming language.";

The description should not end with a period.
