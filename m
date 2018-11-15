From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Thu, 15 Nov 2018 06:23:26 +0000
Message-ID: <50003.rc233723942@nixpkgs.nixlore.dev>
In-Reply-To: <50003.rc232197947@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.rc232197947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r233723942
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -1,9 +1,142 @@
> [...]
> +, "@webassemblyjs/wasm-strip"
> +, "@webassemblyjs/wasm-text-gen"
> +, "@webassemblyjs/wast-refmt"
> +, "webdrvr"
> +, "webpack"
> +, "webtorrent-cli"
> +, "web-ext"
> +, "wring"

@Mic92 it is working as intended. But I don't think removing it would be a big loss if it is causing problems.
