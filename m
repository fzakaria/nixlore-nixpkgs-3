From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Thu, 15 Nov 2018 07:06:03 +0000
Message-ID: <50003.rc233730701@nixpkgs.nixlore.dev>
In-Reply-To: <50003.rc232190512@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.rc232190512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r233730701
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -1,9 +1,142 @@
> [...]
>  , "node-pre-gyp"
> +, "nodemon"
> +, "node-red"
> +, { "node-uptime": "https://github.com/fzaninotto/uptime/tarball/1c65756575f90f563a752e2a22892ba2981c79b7" }
> +, "npm"
> +, { "npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0" }
> +, "npm-check-updates"
> +, "nsp"

thanks i forgot about this artifact, we already moved over to `npm audit`
