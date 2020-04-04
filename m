From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashi-ui: init at 1.3.8
Date: Sat, 04 Apr 2020 22:15:13 +0000
Message-ID: <84286.rc403539952@nixpkgs.nixlore.dev>
In-Reply-To: <84286.patch.b987b25c7cdb@nixpkgs.nixlore.dev>
References: <84286@nixpkgs.nixlore.dev> <84286.patch.b987b25c7cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84286#discussion_r403539952
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hashi-ui/default.nix b/pkgs/servers/hashi-ui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    install -m755 -D $src $out/bin/hashi-ui
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/jippi/hashi-ui;

```suggestion
    homepage = "https://github.com/jippi/hashi-ui";
```
