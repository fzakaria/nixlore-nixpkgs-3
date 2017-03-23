From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stog: init at 0.17.0
Date: Thu, 23 Mar 2017 18:59:10 +0000
Message-ID: <24241.rc107756131@nixpkgs.nixlore.dev>
In-Reply-To: <24241.patch.48bc2f8eb45d@nixpkgs.nixlore.dev>
References: <24241@nixpkgs.nixlore.dev> <24241.patch.48bc2f8eb45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24241#discussion_r107756131
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stog/default.nix b/pkgs/applications/misc/stog/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ findlib omd ];
> +
> +  createFindlibDestdir = true;
> +
> +  patches = ./install.patch;
> +
> +  meta = with stdenv.lib; {
> +    description = "XML documents and web site compiler.";

Descriptions are preferred without a final period.
