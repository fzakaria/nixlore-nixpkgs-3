From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:35:17 +0000
Message-ID: <48637.rc226487217@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226132147@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226132147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226487217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/contractor/default.nix b/pkgs/desktops/elementary/contractor/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    gobjectIntrospection
> +    meson
> +    ninja
> +    pkgconfig
> +    libgee

I do not see how could this cause an error in `buildInputs` but not in `nativeBuildInputs`.
