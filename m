From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edex-ui: init at 2.2.2
Date: Mon, 26 Nov 2018 19:24:50 +0000
Message-ID: <51006.rc236393259@nixpkgs.nixlore.dev>
In-Reply-To: <51006.patch.b3e4a426fa0d@nixpkgs.nixlore.dev>
References: <51006@nixpkgs.nixlore.dev> <51006.patch.b3e4a426fa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51006#discussion_r236393259
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/edex-ui/default.nix b/pkgs/applications/misc/edex-ui/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      --add-flags \
> +        "$out/share/edex-ui/src --without-update" \
> +        "''${gappsWrapperArgs[@]}" \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ xsel xdg_utils ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A fullscreen desktop application resembling a sci-fi computer interface.";

```suggestion
    description = "A fullscreen desktop application resembling a sci-fi computer interface";
```
