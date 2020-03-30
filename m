From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] babashka: 0.0.71 -> 0.0.78
Date: Mon, 30 Mar 2020 14:07:12 +0000
Message-ID: <83776.rc400219607@nixpkgs.nixlore.dev>
In-Reply-To: <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev> <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776#discussion_r400219607
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bb $out/bin/bb
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Clojure babushka for the grey areas of Bash.";

No end point here.

`description = "A Clojure babushka for the grey areas of Bash";`
