From: "nocoolnametom" <nocoolnametom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: init at 3.4.0
Date: Mon, 13 Feb 2017 19:53:21 +0000
Message-ID: <22725.rc100882140@nixpkgs.nixlore.dev>
In-Reply-To: <22725.rc100797202@nixpkgs.nixlore.dev>
References: <22725@nixpkgs.nixlore.dev> <22725.rc100797202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22725#discussion_r100882140
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, pkgs, lib, python, pythonPackages }:

Thanks for the feedback. I'm still new to Nix... I'll get that updated.
