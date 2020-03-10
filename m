From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Tue, 10 Mar 2020 12:17:46 +0000
Message-ID: <79699.rc390273078@nixpkgs.nixlore.dev>
In-Reply-To: <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev> <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#discussion_r390273078
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "hobbes";
> +    rev = "8f920f320223f301a3e732e478a2facafd94687a";
> +    sha256 = "0av6wp3gsjnil2j8xfn3rkx2r50sfcaq19d7a8bpnfhq2z8q67kg";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gcc6

Should be removed, see above.
