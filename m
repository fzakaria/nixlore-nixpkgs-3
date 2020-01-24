From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enum4linux: init at 0.8.9
Date: Fri, 24 Jan 2020 01:11:09 +0000
Message-ID: <78311.rc370434540@nixpkgs.nixlore.dev>
In-Reply-To: <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
References: <78311@nixpkgs.nixlore.dev> <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78311#discussion_r370434540
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux/default.nix b/pkgs/tools/security/enum4linux/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "41334df0cb1ba82db9e3212981340372bb355a8160073331d2a1610908a62d85";
> +  };
> +
> +  phases = "unpackPhase installPhase fixupPhase";
> +
> +  buildInputs = [samba perl];
> +
> +  unpackPhase = ''

The `unpackPhase` is taken care of automagically so there is no need for you to define this. Please omit.
