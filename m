From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] PHP maintainer team
Date: Sun, 19 Apr 2020 20:58:47 +0000
Message-ID: <85575.rc410989958@nixpkgs.nixlore.dev>
In-Reply-To: <85575.patch.9be2cbf27b82@nixpkgs.nixlore.dev>
References: <85575@nixpkgs.nixlore.dev> <85575.patch.9be2cbf27b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85575#discussion_r410989958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/php/pcre.nix b/nixos/tests/php/pcre.nix
> @@ -1,7 +1,9 @@
>  let
>    testString = "can-use-subgroups";
> -in import ../make-test-python.nix ({ ...}: {
> +in import ../make-test-python.nix ({pkgs, ...}: {

Why not just use `lib`?
