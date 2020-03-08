From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romdirfs: init at 1.2
Date: Sun, 08 Mar 2020 12:39:37 +0000
Message-ID: <80013.rc389365511@nixpkgs.nixlore.dev>
In-Reply-To: <80013.rc389365101@nixpkgs.nixlore.dev>
References: <80013@nixpkgs.nixlore.dev> <80013.rc389365101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80013#discussion_r389365511
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/romdirfs/default.nix b/pkgs/tools/filesystems/romdirfs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mlafeldt";
> +    repo = "romdirfs";
> +    rev = "v${version}";
> +    sha256 = "1jbsmpklrycz5q86qmzvbz4iz2g5fvd7p9nca160aw2izwpws0g7";
> +  };
> +
> +  buildInputs = [ cmake fuse pkgconfig ];

So right, ho i missed it.
