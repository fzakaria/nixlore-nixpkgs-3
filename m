From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pounce: init at 1.0p1
Date: Tue, 03 Dec 2019 15:30:43 +0000
Message-ID: <74912.rc353247938@nixpkgs.nixlore.dev>
In-Reply-To: <74912.patch.2a06e1521fe2@nixpkgs.nixlore.dev>
References: <74912@nixpkgs.nixlore.dev> <74912.patch.2a06e1521fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74912#discussion_r353247938
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, libressl, fetchzip, fetchpatch }:
> +stdenv.mkDerivation rec {

```suggestion

stdenv.mkDerivation rec {
```
