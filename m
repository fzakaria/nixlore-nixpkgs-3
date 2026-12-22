From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 08:56:16 +0000
Message-ID: <605737.rc5014344770@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.d84e31815ffa@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.d84e31815ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014344770
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085616.a61y_VCVN9mZlbF4DaBbVjK4aHZ1a-KpEt7JupYxHOA@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "knot-server"
> +    "--package"
> +    "knot-migrate"
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    protobuf

```suggestion
```

Only the Go packages in tangled make use of protobuf
