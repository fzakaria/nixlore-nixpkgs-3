From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add libcoap
Date: Fri, 31 May 2019 17:31:39 +0000
Message-ID: <62320.rc289483677@nixpkgs.nixlore.dev>
In-Reply-To: <62320.patch.14210075f1f0@nixpkgs.nixlore.dev>
References: <62320@nixpkgs.nixlore.dev> <62320.patch.14210075f1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62320#discussion_r289483677
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
> @@ -0,0 +1,30 @@
> +{ fetchFromGitHub, automake, autoconf, which, libtool, stdenv }:
> +stdenv.mkDerivation {
> +  name = "libcoap";

```suggestion
  pname = "libcoap";
```
