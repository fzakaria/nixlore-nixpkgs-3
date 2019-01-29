From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sphinx-argparse: init at 0.2.5
Date: Tue, 29 Jan 2019 06:39:00 +0000
Message-ID: <54233.rc251707602@nixpkgs.nixlore.dev>
In-Reply-To: <54233.rc251197204@nixpkgs.nixlore.dev>
References: <54233@nixpkgs.nixlore.dev> <54233.rc251197204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54233#discussion_r251707602
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-argparse/default.nix b/pkgs/development/python-modules/sphinx-argparse/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.2.5";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "05wc8f5hb3jsg2vh2jf7jsyan8d4i09ifrz2c8fp6f7x1zw9iav0";
> +  };
> +
> +  propagatedBuildInputs = [
> +    CommonMark

None. Removed.
