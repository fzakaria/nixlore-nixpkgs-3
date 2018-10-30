From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 05:21:32 +0000
Message-ID: <49431.rc229178920@nixpkgs.nixlore.dev>
In-Reply-To: <49431.patch.7cbf1e764816@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev> <49431.patch.7cbf1e764816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#discussion_r229178920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/regextester/default.nix b/pkgs/applications/misc/regextester/default.nix
> @@ -6,44 +6,47 @@
> [...]
> +    vala
> +    wrapGAppsHook
>    ];
>    buildInputs = [
>      gtk3
>      granite
> +    gnome3.defaultIconTheme
> +    gnome3.glib

Just use top-level glib.
