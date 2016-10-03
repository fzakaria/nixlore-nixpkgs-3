From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nim
Date: Mon, 03 Oct 2016 21:03:43 +0000
Message-ID: <19208.rc81639621@nixpkgs.nixlore.dev>
In-Reply-To: <19208.patch.8852c5144f23@nixpkgs.nixlore.dev>
References: <19208@nixpkgs.nixlore.dev> <19208.patch.8852c5144f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19208#discussion_r81639621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nimble/default.nix b/pkgs/development/tools/nimble/default.nix
> @@ -3,13 +3,13 @@
> [...]
>      owner = "nim-lang";
>      repo = "nimble";
>      rev = "v${version}";
> -    sha256 = "1l477f1zlqpc738jg47pz599cwjasgy9jqdsplj3ywd12xfqpc96";
> +    sha256 = "12znxzj1j5fflw2mkkrns9n7qg6sf207652zrdyf7h2jdyzzb73x";
>    };
>  
>    buildInputs = [ nim ];

this package does not build on darwin, because patchelf, does not exists there: https://hydra.nixos.org/build/41536593/nixlog/1
