From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 21:59:19 +0000
Message-ID: <48637.rc226479505@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226479505
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/wingpanel/default.nix b/pkgs/desktops/elementary/wingpanel/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    updateScript = elementary.updateScript {
> +      repoName = pname;
> +    };
> +  };
> +
> +  nativeBuildInputs = [
> +    appstream
> +    appstream-glib

Are both appstream packages necessary? I do not see either used.
