From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: adding (python*Full) aliases for all versions of cpython
Date: Sun, 13 Nov 2016 14:46:27 +0000
Message-ID: <20350.rc87713833@nixpkgs.nixlore.dev>
In-Reply-To: <20350.rc87712751@nixpkgs.nixlore.dev>
References: <20350@nixpkgs.nixlore.dev> <20350.rc87712751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20350#discussion_r87713833
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5549,7 +5549,13 @@ in
>    # These are for compatibility and should not be used inside Nixpkgs.
>    pythonFull = python.override{x11Support=true;};
>    python2Full = python2.override{x11Support=true;};
> +  python26Full = python26.override{x11Support=true;};

it starts a build that is all i care at this moment (small steps). i'll look into python26 before 2016 ends
