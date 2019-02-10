From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 23:48:07 +0000
Message-ID: <55534.rc255363138@nixpkgs.nixlore.dev>
In-Reply-To: <55534.rc255356387@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.rc255356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255363138
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, dateutil, future, requests, beautifulsoup4 }:

Right, pretty much as I thought (though wasn't sure of the expected name (`with$feature`).
