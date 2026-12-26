From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client6: init at 6.0.3
Date: Sat, 26 Dec 2026 19:46:29 +0000
Message-ID: <605954.rc5062481850@nixpkgs.nixlore.dev>
In-Reply-To: <605954.rc5021857106@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev> <605954.rc5021857106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954#discussion_r5062481850
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  kdePackages,
> +  # buildInputs
> +  sqlite,
> +  libsecret,
> +  libre-graph-api-cpp-qt-client,
> +  kdsingleapplication,
> +  ## darwin only
> +  libinotify-kqueue,

Thanks for all the suggestions! I have taken most of them.

For this one, you are right that the code makes them obvious. But I often find that a big list can get unwieldy, and I prefer to add extra notes to keep things tidy. As long as I am the maintainer of this package, I'd prefer some extra notes just for myself, within the contributors' guidelines.
