From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault-bin: init at 1.1.3
Date: Tue, 23 Jul 2019 17:51:22 +0000
Message-ID: <65166.rc306451437@nixpkgs.nixlore.dev>
In-Reply-To: <65166.patch.558cdf0e1124@nixpkgs.nixlore.dev>
References: <65166@nixpkgs.nixlore.dev> <65166.patch.558cdf0e1124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65166#discussion_r306451437
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vault-${version}";

Can you please change name to `vault-bin-${version}`, if you query profile packages bi name, it will be easier to see which vault have you installed.
