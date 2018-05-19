From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmetro: init => unstable-20180426
Date: Sat, 19 May 2018 16:27:42 +0000
Message-ID: <39673.rc189438774@nixpkgs.nixlore.dev>
In-Reply-To: <39673.patch.5afc312691e9@nixpkgs.nixlore.dev>
References: <39673@nixpkgs.nixlore.dev> <39673.patch.5afc312691e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39673#discussion_r189438774
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webmetro/default.nix b/pkgs/servers/webmetro/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mid-stream.
> +
> +    Cluster timestamps are rewritten to be monotonic, so multiple
> +    (compatibly-encoded) webm files can be chained together without
> +    clients needing to reconnect.
> +    '';
> +
> +    Simple relay server for broadcasting a WebM stream";

This line shouldn't be here and causes a syntax error
