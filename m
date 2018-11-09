From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: init at 3.0.0
Date: Fri, 09 Nov 2018 13:06:37 +0000
Message-ID: <49956.rc232246205@nixpkgs.nixlore.dev>
In-Reply-To: <49956.patch.897bce9b8326@nixpkgs.nixlore.dev>
References: <49956@nixpkgs.nixlore.dev> <49956.patch.897bce9b8326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49956#discussion_r232246205
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoPackage
> +, fetchFromGitHub
> +, lib
> +, stdenv

You don't really need it, it seems? Just keep `lib` here.
