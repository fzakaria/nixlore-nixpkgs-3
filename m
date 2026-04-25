From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 25 Apr 2026 18:46:34 +0000
Message-ID: <513364.rc3142407669@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3142249678@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3142249678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3142407669
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425184634.wW4A3Vl7Z49uXXTJ3M5oQ-2lQ0mDnnBByu_LtXTfH9A@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    libx11
> +    libxext
> +    tcl
> +    tk
> +    tk.dev
> +  ];
> +
> +  configureFlags = [

Check, I removed them.
