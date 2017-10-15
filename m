From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sun, 15 Oct 2017 12:46:10 +0000
Message-ID: <30429.rc144718748@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r144718748
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpg/default.nix b/pkgs/development/python-modules/gpg/default.nix
> @@ -1,18 +1,13 @@
> [...]
>  , fetchPypi, libgpgerror, swig2
>  , gpgme
>  , withManpage ? true }:
>  
> -with pythonPackages;
> -
> -
> -

This change uncovers that the library still fails to build on python3. But I have not investigated the reason for that.
