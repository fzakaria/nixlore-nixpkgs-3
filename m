From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Tue, 31 Mar 2020 02:17:51 +0000
Message-ID: <83579.rc400602960@nixpkgs.nixlore.dev>
In-Reply-To: <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r400602960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "pdesaulniers";
> +    repo = "wolf-spectrum";
> +    rev = "v${version}";
> +    sha256 = "17db1jlj7vb1xyvkdhhrsvdbwb7jqw6i4168cdvlj3yvn2ra8gpm";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = with pkgs; [ pkgconfig ];

canonical name over alias
```suggestion
  nativeBuildInputs = with pkgs; [ pkg-config ];
```
