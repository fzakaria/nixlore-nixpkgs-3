From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sat, 01 Oct 2016 10:16:03 +0000
Message-ID: <18868.rc81447720@nixpkgs.nixlore.dev>
In-Reply-To: <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r81447720
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gtk2
> +    pango
> +    cairo
> +    atk
> +    gdk_pixbuf
> +    jasper
> +  ];
> +    libPath = stdenv.lib.makeLibraryPath ([

Check your indentation - you're slipping into four spaces here where 2 spaces is common
