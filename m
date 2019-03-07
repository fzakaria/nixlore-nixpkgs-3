From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appeditor: init at 1.1.0
Date: Thu, 07 Mar 2019 04:03:26 +0000
Message-ID: <56939.rc263230875@nixpkgs.nixlore.dev>
In-Reply-To: <56939.patch.40d208053482@nixpkgs.nixlore.dev>
References: <56939@nixpkgs.nixlore.dev> <56939.patch.40d208053482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56939#discussion_r263230875
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appeditor/default.nix b/pkgs/applications/misc/appeditor/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pantheon.vala
> +    pkgconfig
> +    python3
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    gtk3

```suggestion
    gtk3
    glib
```
