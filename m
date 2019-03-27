From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exonerate: init at 2.4.0
Date: Wed, 27 Mar 2019 09:16:10 +0000
Message-ID: <58377.rc269464606@nixpkgs.nixlore.dev>
In-Reply-To: <58377.rc269324452@nixpkgs.nixlore.dev>
References: <58377@nixpkgs.nixlore.dev> <58377.rc269324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58377#discussion_r269464606
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/exonerate/default.nix b/pkgs/applications/science/biology/exonerate/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchurl {
> +    url = "http://ftp.ebi.ac.uk/pub/software/vertebrategenomics/exonerate/${name}.tar.gz";
> +    sha256 = "0hj0m9xygiqsdxvbg79wq579kbrx1mdrabi2bzqz2zn9qwfjcjgq";
> +  };
> +
> +  doCheck = true;
> +
> +  buildInputs = [ glib pkgconfig ];

Yes, I fixed that, thanks!
