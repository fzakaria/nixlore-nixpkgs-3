From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sacad: init at 2.0.6
Date: Wed, 31 Jan 2018 16:24:40 +0000
Message-ID: <34458.rc165106772@nixpkgs.nixlore.dev>
In-Reply-To: <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev> <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458#discussion_r165106772
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web_cache/default.nix b/pkgs/development/python-modules/web_cache/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "05mmxf5f312mi9g417zad20f8v76wjm36b0v75x96diffccaafp0";
> +  };
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.
