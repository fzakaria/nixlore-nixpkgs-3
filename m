From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 13:18:01 +0000
Message-ID: <43133.rc200812193@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200812193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsignon-glib/default.nix b/pkgs/development/libraries/libgsignon-glib/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "--enable-gtk-doc"
> +    "--enable-dbus-type=session"
> +    "--enable-python"
> +  ];
> +
> +  LC_ALL = "en_US.UTF-8";
> +
> +  patches = [ ./werror.patch ];

Could you report the error requiring the patch and add a comment pointing to the issue?
