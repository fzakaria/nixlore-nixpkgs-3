From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Wed, 23 Jul 2025 02:26:45 +0000
Message-ID: <361923.rc2224179377@nixpkgs.nixlore.dev>
In-Reply-To: <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev> <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#discussion_r2224179377
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250723022645.eVeBvu61lpyBKn-5J77Ju47Q0bMAfnMReNkkDam3kYE@z>

> diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "crazyscot";
> +    repo = "qcp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SMu4Laqc9i4U5UgoILlKasWx6E642RscKapTf4WcglM=";
> +  };
> +
> +  useFetchCargoVendor = true;

it's now the default
```suggestion
```
