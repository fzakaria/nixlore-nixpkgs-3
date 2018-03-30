From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.32.2 -> 0.36.1
Date: Fri, 30 Mar 2018 18:55:26 +0000
Message-ID: <38131.rc178350155@nixpkgs.nixlore.dev>
In-Reply-To: <38131.patch.ca2128f49048@nixpkgs.nixlore.dev>
References: <38131@nixpkgs.nixlore.dev> <38131.patch.ca2128f49048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38131#discussion_r178350155
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/deps.nix b/pkgs/applications/misc/hugo/deps.nix
> @@ -72,16 +72,7 @@
> [...]
> -      url = "https://github.com/dchest/cssmin";
> -      rev = "fb8d9b44afdc258bfff6052d3667521babcb2239";
> -      sha256 = "09sdijfx5d05z4cd5k6lhl7k3kbpdf2amzlngv15h5v0fff9qw4s";
> -    };
> -  }
> -  {
> -    goPackagePath = "github.com/dlclark/regexp2";
> +    goPackagePath = "github.com/disintegration/imaging";

This line seems suspect, maybe @monotux didn't update the deps with go2nix?
