From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmi: init at 0.5.0
Date: Tue, 02 May 2017 14:14:18 +0000
Message-ID: <25433.rc114327822@nixpkgs.nixlore.dev>
In-Reply-To: <25433.patch.6f430787cd6b@nixpkgs.nixlore.dev>
References: <25433@nixpkgs.nixlore.dev> <25433.patch.6f430787cd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25433#discussion_r114327822
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libsmi/default.nix b/pkgs/tools/misc/libsmi/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://www.ibr.cs.tu-bs.de/projects/libsmi/download/${name}.tar.gz";
> +    sha256 = "1lslaxr2qcj6hf4naq5n5mparfhmswsgq4wa7zm2icqvvgdcq6pj";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    desc = "A Library to Access SMI MIB Information";

`desc -> description`

Please indicate a `license` and `homepage` as well
