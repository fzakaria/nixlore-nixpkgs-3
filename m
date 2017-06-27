From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Tue, 27 Jun 2017 20:30:37 +0000
Message-ID: <26584.rc124387152@nixpkgs.nixlore.dev>
In-Reply-To: <26584.patch.e33c7fa4c126@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev> <26584.patch.e33c7fa4c126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#discussion_r124387152
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    gcc-arm-embedded
> +    libftdi
> +    python
> +    pythonPackages.intelhex

How is this package used? As an application?
