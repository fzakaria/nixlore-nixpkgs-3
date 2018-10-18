From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 01:27:10 +0000
Message-ID: <48637.rc226144313@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226135556@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226135556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226144313
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/elementary-greeter/default.nix b/pkgs/desktops/elementary/elementary-greeter/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +      # dbus-launch needed in path
> +      --prefix PATH : "${dbus}/bin"
> +
> +      # for `wingpanel -g`
> +      --prefix PATH : "${wingpanel-with-indicators}/bin"
> +
> +      # TODO: they should be using meson for this

I think I meant they could use meson to get an absolute path
