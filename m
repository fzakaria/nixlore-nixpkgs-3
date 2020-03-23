From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Mon, 23 Mar 2020 15:34:57 +0000
Message-ID: <81079.rc396542785@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc396110448@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc396110448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r396542785
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch b/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch
> @@ -0,0 +1,45 @@
> [...]
> +index 421a2aa..6b84ef9 100644
> +--- a/extension.js
> ++++ b/extension.js
> +@@ -6,6 +6,7 @@
> +             GIRepository.Repository.prepend_search_path("/usr/lib/" + path);
> +         }
> +     );
> ++    GIRepository.Repository.prepend_search_path('@clutter@');

Sorry, I'm gonna fix it.
