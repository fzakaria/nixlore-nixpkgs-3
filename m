From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: adding (python*Full) aliases for all versions of cpython
Date: Sun, 13 Nov 2016 14:21:32 +0000
Message-ID: <20350.rc87713361@nixpkgs.nixlore.dev>
In-Reply-To: <20350.rc87712751@nixpkgs.nixlore.dev>
References: <20350@nixpkgs.nixlore.dev> <20350.rc87712751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20350#discussion_r87713361
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5549,7 +5549,13 @@ in
>    # These are for compatibility and should not be used inside Nixpkgs.
>    pythonFull = python.override{x11Support=true;};
>    python2Full = python2.override{x11Support=true;};
> +  python26Full = python26.override{x11Support=true;};

the python26 expression doesn't take x11Support, since I never modified that expression.
