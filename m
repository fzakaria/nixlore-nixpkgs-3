From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plexamp: init
Date: Tue, 21 Jul 2020 04:11:03 +0000
Message-ID: <85408.rc457824718@nixpkgs.nixlore.dev>
In-Reply-To: <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
References: <85408@nixpkgs.nixlore.dev> <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85408#discussion_r457824718
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  pname = "plexamp";
> +  version = "3.0.3";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
> +    sha256 = "1rh608kcpdx04p2w2nl94b9p96i37sij5shjhgvak041s64wbpg5";

```suggestion
    sha256 = "11hgcysa1x9yqvha6ri4vl1zk8gf8vhcpnh3j38wg9ncd7nz5k2v";
```

Updated `sha256` for version 3.1.1
