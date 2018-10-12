From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eradicate: init at 0.2.1
Date: Fri, 12 Oct 2018 09:27:59 +0000
Message-ID: <47894.rc224725048@nixpkgs.nixlore.dev>
In-Reply-To: <47894.patch.6c3f99973299@nixpkgs.nixlore.dev>
References: <47894@nixpkgs.nixlore.dev> <47894.patch.6c3f99973299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47894#discussion_r224725048
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eradicate/default.nix b/pkgs/development/python-modules/eradicate/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "092zmck919bn6sl31ixrzhn88g9nvhwzmwzpq8dzgn6c8k2h3bzr";
> +  };
> +
> +  meta = with lib; {
> +    description = "eradicate removes commented-out code from Python files.";
> +    homepage = https://github.com/myint/eradicate;
> +    license = [ licenses.mit ];
> +

(minor) useless blank line
