From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add 4 companion apps for applications/audio/fldigi
Date: Tue, 02 Oct 2018 19:38:21 +0000
Message-ID: <47677.rc222085043@nixpkgs.nixlore.dev>
In-Reply-To: <47677.patch.e6fc7dfb8eb3@nixpkgs.nixlore.dev>
References: <47677@nixpkgs.nixlore.dev> <47677.patch.e6fc7dfb8eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47677#discussion_r222085043
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fllog/default.nix b/pkgs/applications/misc/fllog/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "mirror://sourceforge/fldigi/${name}.tar.gz";
> +    sha256 = "042j1g035338vfbl4i9laai8af8iakavar05xn2m4p7ww6x76zzl";
> +  };
> +
> +  buildInputs = [
> +    fltk13
> +    libjpeg
> +    pkgconfig

pkgconfig belongs to `nativeBuildInputs`.
