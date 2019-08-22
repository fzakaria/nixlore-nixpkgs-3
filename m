From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_celluloid:_0.16_=E2=86=92_0.17?=
Date: Thu, 22 Aug 2019 17:43:13 +0000
Message-ID: <67256.rc316804865@nixpkgs.nixlore.dev>
In-Reply-To: <67256.patch.991c1ebeb1a9@nixpkgs.nixlore.dev>
References: <67256@nixpkgs.nixlore.dev> <67256.patch.991c1ebeb1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67256#discussion_r316804865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/celluloid/default.nix b/pkgs/applications/video/celluloid/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    gettext
> +    pkgconfig
> +    desktop-file-utils
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    epoxy

get's rid of a warning, but I still can't see icons.
```suggestion
    epoxy
    hicolor-icon-theme
```
