From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: init at 2016-10-06
Date: Sun, 09 Oct 2016 01:05:08 +0000
Message-ID: <19080.rc82512498@nixpkgs.nixlore.dev>
In-Reply-To: <19080.patch.52626e21a3bb@nixpkgs.nixlore.dev>
References: <19080@nixpkgs.nixlore.dev> <19080.patch.52626e21a3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19080#discussion_r82512498
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/input-fonts/default.nix b/pkgs/data/fonts/input-fonts/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      Input Mono is a monospaced typeface, where all characters occupy
> +      a fixed width. Input Sans and Serif are proportional typefaces
> +      that are designed with all of the features of a good monospace —
> +      generous spacing, large punctuation, and easily distinguishable
> +      characters — but without the limitations of a fixed width.
> +    '';
> +    homepage = http://input.fontbureau.com;
> +    license = licenses.proprietary;

error: attribute ‘proprietary’ missing, at /home/travis/build/NixOS/nixpkgs/pkgs/data/fonts/input-fonts/default.nix:42:15
