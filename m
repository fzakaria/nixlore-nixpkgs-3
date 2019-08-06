From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Tue, 06 Aug 2019 04:41:37 +0000
Message-ID: <65715.rc310878738@nixpkgs.nixlore.dev>
In-Reply-To: <65715.rc310764986@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.rc310764986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r310878738
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -0,0 +1,31 @@
> +{ buildOcaml, ocaml_oasis }:
> +
> +{ name, version, buildInputs ? [], ...

You're right. lets change it to:

```suggestion
{buildInputs ? [], ...
```
