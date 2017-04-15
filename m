From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdrive: init at 2.1.0
Date: Sat, 15 Apr 2017 13:33:50 +0000
Message-ID: <24848.rc111665214@nixpkgs.nixlore.dev>
In-Reply-To: <24848.rc111369442@nixpkgs.nixlore.dev>
References: <24848@nixpkgs.nixlore.dev> <24848.rc111369442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24848#discussion_r111665214
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gdrive/default.nix b/pkgs/applications/networking/gdrive/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit rev;
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage    = https://github.com/prasmussen/gdrive;
> +    description = "A command line utility for interacting with Google Drive";
> +    platforms   = platforms.linux;
> +    license     = licenses.mit;

@Mic92 Yes! I'm not part of `nixpkgs/lib/maintainers.nix`, should I add myself in a separate PR?
