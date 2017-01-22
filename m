From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 14:07:14 +0000
Message-ID: <21822.rc97223439@nixpkgs.nixlore.dev>
In-Reply-To: <21822.rc97219431@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.rc97219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r97223439
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/HEAD.nix b/pkgs/applications/science/logic/coq/HEAD.nix
> @@ -1,31 +1,34 @@
> [...]
>  in
>  
>  stdenv.mkDerivation {
>    name = "coq-${version}";
>  
>    inherit coq-version;
> -  inherit ocaml camlp5;
> +  inherit ocaml findlib lablgtk camlp5;

I know, I was just using 'casting' to describe the parentheses syntax. From the manual, this wasn't stated explicitly, only as an example (`(xlibs)`).
