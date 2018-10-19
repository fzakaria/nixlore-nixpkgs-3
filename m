From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 19 Oct 2018 06:16:03 +0000
Message-ID: <48637.rc226542119@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226485966@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226485966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226542119
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/pantheon-agent-geoclue2/default.nix b/pkgs/desktops/elementary/pantheon-agent-geoclue2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ninja
> +    pkgconfig
> +    vala
> +    wrapGAppsHook
> +   ];
> +
> +  buildInputs = [
> +    dbus-glib

@jtojnar 
This was an honest mistake apparently.
See https://github.com/elementary/pantheon-agent-geoclue2/commit/0b8939ff948120ed0c0746dac598e1cb3b487f6e
https://github.com/elementary/pantheon-agent-geoclue2/issues/24
