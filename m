From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdrive: init at 2.1.0
Date: Thu, 13 Apr 2017 11:46:53 +0000
Message-ID: <24848.rc111369442@nixpkgs.nixlore.dev>
In-Reply-To: <24848.patch.e9380248dd93@nixpkgs.nixlore.dev>
References: <24848@nixpkgs.nixlore.dev> <24848.patch.e9380248dd93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24848#discussion_r111369442
X-GitHub-Login: Mic92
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

Do you want to maintain this package?
