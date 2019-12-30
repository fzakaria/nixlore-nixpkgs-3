From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bandwhich: init at 0.6.0
Date: Mon, 30 Dec 2019 17:23:40 +0000
Message-ID: <76689.rc362046292@nixpkgs.nixlore.dev>
In-Reply-To: <76689.patch.1a477dc8954f@nixpkgs.nixlore.dev>
References: <76689@nixpkgs.nixlore.dev> <76689.patch.1a477dc8954f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76689#discussion_r362046292
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/what/default.nix b/pkgs/tools/networking/what/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, rustPlatform }:

```suggestion
{ darwin, lib, fetchFromGitHub, rustPlatform, stdenv }:
```
