From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:08:14 +0000
Message-ID: <513364.rc3408734465@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408645243@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408645243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408734465
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613230814.7ZEZTmDykZOWN-_EAa0eASIT_NZOwef5UpNr8hvSfXo@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +  buildInputs = [
> +    libx11
> +    libxext
> +    tcl
> +    tk
> +    tk.dev

Yes,, that was idiotic of me; adjusted accordingly.
