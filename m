From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliquer: init at 1.21
Date: Thu, 12 Apr 2018 16:54:09 +0000
Message-ID: <38795.rc181150999@nixpkgs.nixlore.dev>
In-Reply-To: <38795.patch.2c23faa3d81f@nixpkgs.nixlore.dev>
References: <38795@nixpkgs.nixlore.dev> <38795.patch.2c23faa3d81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38795#discussion_r181150999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cliquer/default.nix b/pkgs/development/libraries/science/math/cliquer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://users.aalto.fi/~pat/cliquer.html;
> +    description = "Routines for clique searching";
> +    longDescription = ''
> +      Cliquer is a set of C routines for finding cliques in an arbitrary weighted graph. It uses an exact branch-and-bound algorithm developed by Patric Östergård. It is designed with the aim of being efficient while still being flexible and easy to use.

line breaks
