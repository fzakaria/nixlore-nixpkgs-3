From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 07:16:14 +0000
Message-ID: <64047.rc299333651@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299269222@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299269222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299333651
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,16 +1,31 @@
> [...]
> +, pathlib2
> +, python3
> +, doxygen
> +, ncurses
> +, libpng
> +, gstreamer
> +, wxGTK
> +, python3Packages

thx! good to know
