From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 01 Nov 2018 21:01:41 +0000
Message-ID: <48637.rc230197449@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r230197449
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/elementary-camera/default.nix b/pkgs/desktops/elementary/apps/elementary-camera/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pkgconfig
> +    python3
> +    vala
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    clutter-gst

@jtojnar I think I remember you telling this was missing gstreamer dependencies?
