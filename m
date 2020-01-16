From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: init at 1.1.0
Date: Thu, 16 Jan 2020 18:54:31 +0000
Message-ID: <77808.rc367591205@nixpkgs.nixlore.dev>
In-Reply-To: <77808.patch.8d3e9223ea1f@nixpkgs.nixlore.dev>
References: <77808@nixpkgs.nixlore.dev> <77808.patch.8d3e9223ea1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77808#discussion_r367591205
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/stacer/default.nix b/pkgs/tools/admin/stacer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "0qndzzkbq6abapvwq202kva8j619jdn9977sbqmmfs9zkjz4mbsd";
> +  };
> +
> +  nativeBuildInputs = [ cmake qttools ];
> +
> +  buildInputs = [ qtcharts ];
> +
> +  enableParallelBuilding = true;

this is done by default with cmake
```suggestion
```
