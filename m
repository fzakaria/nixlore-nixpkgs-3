From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Tue, 24 Dec 2019 17:35:06 +0000
Message-ID: <76321.rc361205331@nixpkgs.nixlore.dev>
In-Reply-To: <76321.rc361135060@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.rc361135060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361205331
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "13.0";
> +
> +  /* src = fetchurl {
> +    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
> +    sha256 = "0mw0ybrqj7hvf8lqs5gjzip464hfnixw453lr0mqzlng3b5266wn";
> +  }; */
> +
> +  src = ./.;

See above. Once that is figured out. Also it tries to build pulse from makefile, which I'm trying to avoid since I only need the qpaeq bin
