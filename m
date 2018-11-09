From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: init at 3.0.0
Date: Fri, 09 Nov 2018 15:21:08 +0000
Message-ID: <49956.rc232289051@nixpkgs.nixlore.dev>
In-Reply-To: <49956.rc232246205@nixpkgs.nixlore.dev>
References: <49956@nixpkgs.nixlore.dev> <49956.rc232246205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49956#discussion_r232289051
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoPackage
> +, fetchFromGitHub
> +, lib
> +, stdenv

oh shoot, leftover from go2nix, I’ll remove it.
