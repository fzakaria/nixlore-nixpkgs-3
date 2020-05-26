From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 20:18:02 +0000
Message-ID: <88950.rc430683236@nixpkgs.nixlore.dev>
In-Reply-To: <88950.rc430636726@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.rc430636726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430683236
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ardour5.nix b/pkgs/applications/audio/ardour/ardour5.nix
> @@ -0,0 +1,163 @@
> [...]
> +  ];
> +
> +  wafConfigureFlags = [
> +    "--optimize"
> +    "--docs"
> +    "--use-external-libs"
> +    "--freedesktop"
> +    "--with-backends=jack,alsa,dummy"

Thanks, done.
