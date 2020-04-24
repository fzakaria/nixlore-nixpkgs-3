From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 01:33:50 +0000
Message-ID: <84117.rc414231069@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc414230262@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc414230262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r414231069
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "yuzu-emu";
> +    repo = "${pname}";
> +    fetchSubmodules = true;
> +    rev = "20c42dc9ea8bdc208d9d274350af2ff347876c76";
> +    sha256 = "0s9p5di9kcr8sh6iipv21b74c4dhn37an4khy4y7b9s9y8p1haim";
> +  };
> +
> +  nativeBuildInputs = [ cmake libressl ];

This has been discussed before, this is a special case.
