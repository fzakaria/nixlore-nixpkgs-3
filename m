From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:36:02 +0000
Message-ID: <20090.rc86324853@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.096ec04b8221@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.096ec04b8221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86324853
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/erm_xmpp/0.3.nix b/pkgs/development/ocaml-modules/erm_xmpp/0.3.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildPhase = "ocaml setup.ml -build";
> +  installPhase = "ocaml setup.ml -install";
> +
> +  createFindlibDestdir = true;
> +
> +  meta = {
> +    homepage = https://github.com/hannesm/xmpp;
> +    description = "OCaml based XMPP implementation (fork)";

.
