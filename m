From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Fri, 09 Nov 2018 08:59:41 +0000
Message-ID: <50003.rc232180438@nixpkgs.nixlore.dev>
In-Reply-To: <50003.rc232179423@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.rc232179423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r232180438
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -1,9 +1,142 @@
> [...]
> +, "node2nix"
>  , "node-gyp"
>  , "node-gyp-build"
> +, "node-inspector"
>  , "node-pre-gyp"
> +, "nodemon"
> +, "node-red"
> +, { "node-uptime": "https://github.com/fzaninotto/uptime/tarball/1c65756575f90f563a752e2a22892ba2981c79b7" }

cc @shlevy
