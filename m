From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-protoc-plugin: 4.5.0 -> 6.3.0
Date: Tue, 01 Dec 2026 15:42:15 +0000
Message-ID: <589519.rc4756699688@nixpkgs.nixlore.dev>
In-Reply-To: <589519.patch.02e39868e5a3@nixpkgs.nixlore.dev>
References: <589519@nixpkgs.nixlore.dev> <589519.patch.02e39868e5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589519#discussion_r4756699688
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201154215.NnaCXuZ3K-xUwd9fYSYT_AJrLkMyQuZDM-zNygA9ZgY@z>

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -35,13 +42,27 @@ buildDunePackage (finalAttrs: {
> [...]
>      protobuf
> +    ptime
> +    base64
> +    omd_2
> +    uunf
> +    uucp
> +    uutf
>    ];

Some of these should be propagated (`base64`, `ppx_expect`, `ptime`)
