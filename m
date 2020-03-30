From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] babashka: 0.0.71 -> 0.0.78
Date: Mon, 30 Mar 2020 19:56:38 +0000
Message-ID: <83776.rc400455890@nixpkgs.nixlore.dev>
In-Reply-To: <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev> <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776#discussion_r400455890
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, fetchcurl, lib, graalvm8 }:

```suggestion
{ stdenv, fetchurl, lib, graalvm8 }:
```
