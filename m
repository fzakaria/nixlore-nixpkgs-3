From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Tue, 09 Feb 2021 00:00:07 +0000
Message-ID: <58962.rc572462628@nixpkgs.nixlore.dev>
In-Reply-To: <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r572462628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "eteran";
> +    repo = "edb-debugger";
> +    rev = "3660d40f5beb0321138f03d3aaf7d591408dcc7c";
> +    fetchSubmodules = true;
> +    sha256 = "1v4rvbr26b2xjsnpw5j6037q6pyisjjmwpxqziwbiijdsi9cgf0f";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
