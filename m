From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Fri, 15 Sep 2017 13:08:24 +0000
Message-ID: <29305.rc139143746@nixpkgs.nixlore.dev>
In-Reply-To: <29305.rc138719671@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.rc138719671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r139143746
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,101 @@
> +{ stdenv, buildPythonPackage, fetchPypi, maintainers, platforms, licenses, pkgs, self }:

I'm having some trouble implementing this advice, and associated advice on given repeatedly below on how to remove the associated explicit parameter-setting on the calling side. Could you show me how it's done?
