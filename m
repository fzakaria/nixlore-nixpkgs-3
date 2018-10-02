From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add 4 companion apps for applications/audio/fldigi
Date: Tue, 02 Oct 2018 19:38:47 +0000
Message-ID: <47677.rc222085164@nixpkgs.nixlore.dev>
In-Reply-To: <47677.patch.b560d6499f0b@nixpkgs.nixlore.dev>
References: <47677@nixpkgs.nixlore.dev> <47677.patch.b560d6499f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47677#discussion_r222085164
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flwrap/default.nix b/pkgs/applications/misc/flwrap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "mirror://sourceforge/fldigi/${name}.tar.gz";
> +    sha256 = "0qqivqkkravcg7j45740xfky2q3k7czqpkj6y364qff424q2pppg";
> +  };
> +
> +  buildInputs = [
> +    fltk13
> +    libjpeg
> +    pkgconfig

Here too.
