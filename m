From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: 7.8.15 -> 8.0.1
Date: Wed, 12 Sep 2018 18:25:00 +0000
Message-ID: <46564.rc217140246@nixpkgs.nixlore.dev>
In-Reply-To: <46564.patch.f6c4fff6dc74@nixpkgs.nixlore.dev>
References: <46564@nixpkgs.nixlore.dev> <46564.patch.f6c4fff6dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46564#discussion_r217140246
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotli/default.nix b/pkgs/development/python-modules/brotli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0ssj7mnhpdpk7qnwr49qfd4gxhkmvbli5mhs274pz55cx1xp7xja";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest python/tests

py.test (I know, pytest also exists)
