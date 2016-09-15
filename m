From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Frontc: init at 3.4
Date: Thu, 15 Sep 2016 01:53:25 +0000
Message-ID: <18575.rc78877535@nixpkgs.nixlore.dev>
In-Reply-To: <18575.rc78871089@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev> <18575.rc78871089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575#discussion_r78877535
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frontc/default.nix b/pkgs/development/ocaml-modules/frontc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  meta_file = fetchurl {
> +    url = https://raw.githubusercontent.com/ocaml/opam-repository/0f0e610f6499bdf0151e4170411b4f05e4d076d4/packages/FrontC/FrontC.3.4/files/META;
> +    sha256 = "1flhvwr01crn7d094kby0418s1m4198np85ymjp3b4maz0n7m2mx";
> +  };
> +
> +  opam_patch = fetchurl {

Sorry, that was left over from when I was trying to fix the META file issue.
