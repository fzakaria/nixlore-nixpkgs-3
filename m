From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Tue, 18 Dec 2018 01:51:03 +0000
Message-ID: <52201.rc242383230@nixpkgs.nixlore.dev>
In-Reply-To: <52201.rc242096827@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.rc242096827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r242383230
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00g02b9a6jsl377xb5fmxvkjff3lalw21n430a4zalqyv76dnmgq";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Find the nearest xterm 256 color index for an RGB.";

sorry about that i will give it a through read
