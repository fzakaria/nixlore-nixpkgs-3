From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:27:40 +0000
Message-ID: <48637.rc226485653@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226485653
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/pantheon-agent-geoclue2/default.nix b/pkgs/desktops/elementary/pantheon-agent-geoclue2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    geoclue2
> +    glib
> +    gtk3
> +    libgee
> +   ];
> +
> +  # This should be provided by a post_install.py script
> +  postInstall = ''

Could you add a link to https://github.com/elementary/pantheon-agent-geoclue2/pull/21
