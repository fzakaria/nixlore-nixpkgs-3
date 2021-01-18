From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Mon, 18 Jan 2021 18:12:36 +0000
Message-ID: <65426.rc559733412@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r559733412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sardemff7";
> +    repo = pname;
> +    rev = "67987f8427b722a2edce75678254ad27ae56297d";
> +    sha256 = "0gh86dknzd064y2d8nck4p8r6ci23vwrlhgy1q75mmc0px94gz34";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig intltool ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config intltool ];
```
