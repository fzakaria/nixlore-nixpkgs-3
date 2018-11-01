From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x: add ttf2eot
Date: Thu, 01 Nov 2018 10:05:39 +0000
Message-ID: <49575.rc229992374@nixpkgs.nixlore.dev>
In-Reply-To: <49575@nixpkgs.nixlore.dev>
References: <49575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49575#discussion_r229992374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -6,4 +6,5 @@
>  , "node-gyp-build"
>  , "node-pre-gyp"
>  , "pnpm"
> +, "ttf2eot"

Please add it to `node-packages-v8.json` instead.
