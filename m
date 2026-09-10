From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Thu, 10 Sep 2026 13:29:42 +0000
Message-ID: <557450.rc3979565720@nixpkgs.nixlore.dev>
In-Reply-To: <557450.patch.5cafec6ccf15@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.patch.5cafec6ccf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r3979565720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910132942.rctYnIKkllDN_1Tvet0P-KONeKzVANSrYq8meIMYq6o@z>

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +  fmtSrc = fetchFromGitHub {
> +    owner = "fmtlib";
> +    repo = "fmt";
> +    tag = "12.1.0";
> +    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
> +  };
> +in

Can't we use the ones from nixpkgs?
