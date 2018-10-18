From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:25:23 +0000
Message-ID: <48637.rc226485181@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226485181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard-plugs/about/remove-update-button.patch b/pkgs/desktops/elementary/switchboard-plugs/about/remove-update-button.patch
> @@ -0,0 +1,104 @@
> [...]
> +         return search_results;
> +     }
> + 
> +@@ -157,11 +156,11 @@ public class About.Plug : Switchboard.Plug {
> +             based_off = new Gtk.Label (_("Built on %s").printf (upstream_release));
> +             based_off.set_selectable (true);
> +         }
> +-

Could you drop the whitespace change hunks? Possibly clean it up upstream.
