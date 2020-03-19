From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libslirp: init at 4.2.0
Date: Thu, 19 Mar 2020 06:55:35 +0000
Message-ID: <82905.rc394821881@nixpkgs.nixlore.dev>
In-Reply-To: <82905@nixpkgs.nixlore.dev>
References: <82905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82905#discussion_r394821881
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libslirp/default.nix b/pkgs/tools/networking/libslirp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ glib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "General purpose TCP-IP emulator";
> +    homepage = "https://gitlab.freedesktop.org/slirp/libslirp";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +  };

Please add me to maintainers.
