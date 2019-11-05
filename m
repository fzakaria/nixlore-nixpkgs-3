From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 05 Nov 2019 23:15:04 +0000
Message-ID: <67576.rc342846582@nixpkgs.nixlore.dev>
In-Reply-To: <67576.rc342731326@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.rc342731326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r342846582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -28,50 +32,73 @@
> [...]
> +    libxslt
> +    gobject-introspection
> +    wrapGAppsHook
> +    perl
>    ];
>  
>    buildInputs = [
> +    python3

Bah. Hoping for C wrappers before GIMP 3 is released.
