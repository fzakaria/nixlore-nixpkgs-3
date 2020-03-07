From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Sat, 07 Mar 2020 23:19:42 +0000
Message-ID: <81840.rc389319515@nixpkgs.nixlore.dev>
In-Reply-To: <81840.rc389314402@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.rc389314402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r389319515
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rerrahkr";
> +    repo = "BambooTracker";
> +    rev = "v${version}";
> +    sha256 = "06ij0k5sfns1zakl6qbxr5j91dj1kfj3s5jc3mpqzxc3zpc3avkv";
> +  };
> +
> +  preConfigure = "cd BambooTracker";

Good point, fixed.
