From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris2: init at 0.0.0 (bf5b229)
Date: Thu, 16 Jan 2020 18:04:47 +0000
Message-ID: <76971.rc367568911@nixpkgs.nixlore.dev>
In-Reply-To: <76971.rc363658145@nixpkgs.nixlore.dev>
References: <76971@nixpkgs.nixlore.dev> <76971.rc363658145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76971#discussion_r367568911
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "edwinb";
> +    repo = "Idris2";
> +    rev = "bf5b2298e068ebeaddd70b695426f52ebe67c1ab";
> +    sha256 = "1ixmdy4zbllmpwmvmmqv1rj9a2y243pggf42pdqkvrkjw50zqlyj";
> +  };
> +
> +  version = "0.0.0";

Ok, updated to date-based version format.
