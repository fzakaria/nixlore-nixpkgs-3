From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Thu, 23 Jan 2020 13:58:24 +0000
Message-ID: <78051.rc370131317@nixpkgs.nixlore.dev>
In-Reply-To: <78051.rc368695339@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.rc368695339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r370131317
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    wrapGAppsHook
> +    pkgconfig
> +    # doc generation
> +    gnome-doc-utils
> +    libxslt libxml2
> +  ];
> +
> +  buildInputs = [

Hm, doesn’t fix that.
