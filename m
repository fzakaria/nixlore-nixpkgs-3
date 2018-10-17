From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 17 Oct 2018 23:57:08 +0000
Message-ID: <48637.rc226131660@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226131660
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/elementary-photos/default.nix b/pkgs/desktops/elementary/apps/elementary-photos/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    };
> +  };
> +
> +  nativeBuildInputs = [
> +    appstream
> +    desktop-file-utils
> +    gobjectIntrospection
> +    intltool

Does this still need intltool after meson port?
