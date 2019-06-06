From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opium: init at 0.17.1
Date: Thu, 06 Jun 2019 17:02:41 +0000
Message-ID: <62455.rc291281177@nixpkgs.nixlore.dev>
In-Reply-To: <62455.patch.dd3812725a59@nixpkgs.nixlore.dev>
References: <62455@nixpkgs.nixlore.dev> <62455.patch.dd3812725a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62455#discussion_r291281177
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opium_kernel/default.nix b/pkgs/development/ocaml-modules/opium_kernel/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +	propagatedBuildInputs = [
> +    hmap cohttp-lwt ezjsonm
> +  ];
> +
> +  meta = {
> +		description = "Sinatra like web toolkit for OCaml based on cohttp & lwt";
> +    homepage = https://github.com/rgrinberg/opium;

Quotes round url would be good
