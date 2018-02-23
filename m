From: "JohnJohnstone" <JohnJohnstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add autokey application
Date: Fri, 23 Feb 2018 17:38:00 +0000
Message-ID: <35392.rc170316563@nixpkgs.nixlore.dev>
In-Reply-To: <35392.rc170264271@nixpkgs.nixlore.dev>
References: <35392@nixpkgs.nixlore.dev> <35392.rc170264271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35392#discussion_r170316563
X-GitHub-Login: JohnJohnstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/autokey/default.nix b/pkgs/tools/X11/autokey/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, python3Packages }:

Thank you the package starts building but fails due to dbus-python not being found, which is why i had dbus-python in buildinputs but no sucess
