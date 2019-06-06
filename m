From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 06 Jun 2019 13:56:28 +0000
Message-ID: <61253.rc291195047@nixpkgs.nixlore.dev>
In-Reply-To: <61253.r246584792@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.r246584792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r291195047
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,35 +1,83 @@
> [...]
>  buildPythonPackage rec {
>    pname = "wxPython";
>    version = "4.0.4";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0d9ef4260cb2f3e23ed9dcf6baa905ba585ac7d631613cddc299c4c83463ae29";
> +    sha256 = "0adfccscii4rqbfkqq9isv3mln5s0nlvmxnwv4zf5wxj1hkg97hd";

You don't need to change hash here. The reason why it uses non-standard (in nix) base-16 encoding is because you can see those hashes on PyPi web pages.
