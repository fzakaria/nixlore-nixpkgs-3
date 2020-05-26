From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 22:53:09 +0000
Message-ID: <88767.rc430750639@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc430749731@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc430749731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430750639
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    libxml2
> +    libxkbcommon
> +  ];
> +
> +  patches = [
> +    ./desktop-in.patch

I know, the problem is the desktop file has been renamed so the upstream patch doesn't work
