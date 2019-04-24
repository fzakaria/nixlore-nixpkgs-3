From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xv: init at 0.1.0
Date: Wed, 24 Apr 2019 00:29:09 +0000
Message-ID: <60128.rc277919023@nixpkgs.nixlore.dev>
In-Reply-To: <60128.rc277918753@nixpkgs.nixlore.dev>
References: <60128@nixpkgs.nixlore.dev> <60128.rc277918753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60128#discussion_r277919023
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xv/default.nix b/pkgs/tools/misc/xv/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    description = "A visual hex viewer for the terminal";
> +    longDescription = ''
> +      XV is a terminal hex viewer with a text user interface, written in 100% safe Rust.
> +    '';
> +    homepage    = https://chrisvest.github.io/xv/;
> +    license     = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ lilyball ];
> +    platforms   = platforms.linux ++ platforms.darwin;

I don't know. I actually just copied this `platforms` line from the `hexyl` package. I'm happy to open it up, my problem is I don't know how to test support for other platforms.
