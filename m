From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qogir-theme: init at 2018-11-12
Date: Fri, 28 Dec 2018 09:35:41 +0000
Message-ID: <52918.rc244289891@nixpkgs.nixlore.dev>
In-Reply-To: <52918.rc244081530@nixpkgs.nixlore.dev>
References: <52918@nixpkgs.nixlore.dev> <52918.rc244081530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52918#discussion_r244289891
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/qogir/default.nix b/pkgs/data/themes/qogir/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, gdk_pixbuf, librsvg, gtk-engine-murrine }:
> +
> +stdenv.mkDerivation rec {
> +  name = "qogir-${version}";

Question: Is `pname` and version automatically combined into the name with version? I've only ever seen `pname` in Python packages.
