From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 22:47:22 +0000
Message-ID: <88767.rc430748615@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc430427571@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc430427571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430748615
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    libxml2
> +    libxkbcommon
> +  ];
> +
> +  patches = [
> +    ./rm-dep-libcroco.patch

done
