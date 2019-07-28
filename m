From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zfs replication
Date: Sun, 28 Jul 2019 07:48:25 +0000
Message-ID: <65407.rc307989908@nixpkgs.nixlore.dev>
In-Reply-To: <65407.patch.2e7355ff13a5@nixpkgs.nixlore.dev>
References: <65407@nixpkgs.nixlore.dev> <65407.patch.2e7355ff13a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65407#discussion_r307989908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringcase/default.nix b/pkgs/development/python-modules/stringcase/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkInputs = [];
> +
> +  buildInputs = [];
> +
> +  propagatedBuildInputs = [];
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
