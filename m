From: "marmarek" <marmarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qubes-core-vchan-xen: init at 4.1.2
Date: Tue, 01 Oct 2019 21:02:51 +0000
Message-ID: <70204.rc330274102@nixpkgs.nixlore.dev>
In-Reply-To: <70204.patch.ffa991e7a0ee@nixpkgs.nixlore.dev>
References: <70204@nixpkgs.nixlore.dev> <70204.patch.ffa991e7a0ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70204#discussion_r330274102
X-GitHub-Login: marmarek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, xen_4_10 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qubes-core-vchan-xen";
> +  version = "4.1.0";

4.1.2 has said improvements.
