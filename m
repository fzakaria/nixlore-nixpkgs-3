From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-kafka: init at 0.4
Date: Fri, 22 Nov 2019 07:53:35 +0000
Message-ID: <73584.rc349467358@nixpkgs.nixlore.dev>
In-Reply-To: <73584.patch.fb66ede5e127@nixpkgs.nixlore.dev>
References: <73584@nixpkgs.nixlore.dev> <73584.patch.fb66ede5e127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73584#discussion_r349467358
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kafka/default.nix b/pkgs/development/ocaml-modules/kafka/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "didier-wenzek";
> +    repo = "ocaml-kafka";
> +    rev = version;
> +    sha256 = "0lb8x0wh7sf8v9mjwhq32azjz54kw49fsjfb7m76z4nhxfkjw5hy";
> +  };
> +
> +  buildInputs = [ base cmdliner ocaml_lwt zlib ];

```suggestion
  buildInputs = [ base cmdliner ocaml_lwt ];
```
