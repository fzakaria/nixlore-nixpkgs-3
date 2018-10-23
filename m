From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Tue, 23 Oct 2018 13:50:05 +0000
Message-ID: <48823.rc227399520@nixpkgs.nixlore.dev>
In-Reply-To: <48823.rc227233838@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev> <48823.rc227233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#discussion_r227399520
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ocaml-ppx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1i7rsbs00p43362yv7z7dw0qsnv7vjf630qk676qvfg7kg422w6j";
> +  };
> +
> +  nativeBuildInputs = [

I think I took it from the opam file. But anyways, I can try to reduce the dependencies.
