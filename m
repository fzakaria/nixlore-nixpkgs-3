From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add 4 companion apps for applications/audio/fldigi
Date: Tue, 02 Oct 2018 19:38:28 +0000
Message-ID: <47677.rc222085083@nixpkgs.nixlore.dev>
In-Reply-To: <47677.patch.f95183f34515@nixpkgs.nixlore.dev>
References: <47677@nixpkgs.nixlore.dev> <47677.patch.f95183f34515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47677#discussion_r222085083
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flmsg/default.nix b/pkgs/applications/misc/flmsg/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "mirror://sourceforge/fldigi/${name}.tar.gz";
> +    sha256 = "1kdlwhxsw02pas9d0kakkq2713wj1m4q881f6am5aq4x8n01f4xw";
> +  };
> +
> +  buildInputs = [
> +    fltk13
> +    libjpeg
> +    pkgconfig

here too
