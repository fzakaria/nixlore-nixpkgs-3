From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Tue, 02 Jun 2020 12:09:12 +0000
Message-ID: <49054.rc433826543@nixpkgs.nixlore.dev>
In-Reply-To: <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev> <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#discussion_r433826543
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, pythonPackages }:

And than we can list all python modules here explicit instead of pythonPackages.
