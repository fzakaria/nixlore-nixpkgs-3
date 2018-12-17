From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Mon, 17 Dec 2018 10:06:21 +0000
Message-ID: <52201.rc242087010@nixpkgs.nixlore.dev>
In-Reply-To: <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r242087010
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00g02b9a6jsl377xb5fmxvkjff3lalw21n430a4zalqyv76dnmgq";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Find the nearest xterm 256 color index for an RGB. ";
> +    longDescription = "Return the nearest xterm 256 color code for rgb inputs.";

I’m not sure this really adds anything.
