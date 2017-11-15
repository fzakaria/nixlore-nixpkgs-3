From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 20:15:45 +0000
Message-ID: <31574.rc151240002@nixpkgs.nixlore.dev>
In-Reply-To: <31574.patch.489fd5a7ce5d@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.patch.489fd5a7ce5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151240002
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "yandex";
> +    repo = "gixy";
> +    rev = "v${version}";
> +    sha256 = "0dg8j8pqlzdvmyfkphrizfqzggr64npb9mnm1dcwm6c3z6k2b0ii";
> +  };
> +
> +  patchPhase = ''

postPatch
