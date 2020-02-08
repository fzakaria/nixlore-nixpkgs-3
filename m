From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 21:16:56 +0000
Message-ID: <79468.rc376735004@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376647956@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376647956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376735004
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec-bsc/default.nix b/pkgs/development/compilers/bluespec-bsc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    owner  = "B-Lang-org";
> +    repo   = "bsc";
> +    rev    = "553f21df9fa4703fe117720862997390024304d2";
> +    sha256 = "1dqrkm8j2pki8hc4c5i4xl0jxba21y3wf589xrw8849yld6qgpki";
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;

Okay, I had another occurence, and decided to set `enableParallelBuilding = false;`, and opened https://github.com/B-Lang-org/bsc/issues/38.
