From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aragorn: init at 1.2.38
Date: Sun, 14 Apr 2019 02:09:42 +0000
Message-ID: <58354.rc275138087@nixpkgs.nixlore.dev>
In-Reply-To: <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
References: <58354@nixpkgs.nixlore.dev> <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58354#discussion_r275138087
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
> @@ -0,0 +1,28 @@
> +{stdenv, fetchurl }:

```suggestion
{ stdenv, fetchurl }:
```
