From: "monotux" <monotux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.32.2 -> 0.36.1
Date: Sat, 31 Mar 2018 08:29:32 +0000
Message-ID: <38131.rc178426671@nixpkgs.nixlore.dev>
In-Reply-To: <38131.rc178350155@nixpkgs.nixlore.dev>
References: <38131@nixpkgs.nixlore.dev> <38131.rc178350155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38131#discussion_r178426671
X-GitHub-Login: monotux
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

I tried to merge the updates from master to this branch, but I guess I didn't do a very good job :)

Next time I attempt this I will try to _really_ understand how the tooling works.
