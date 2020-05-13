From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.1.1
Date: Wed, 13 May 2020 15:38:04 +0000
Message-ID: <86694.rc424536380@nixpkgs.nixlore.dev>
In-Reply-To: <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
References: <86694@nixpkgs.nixlore.dev> <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86694#discussion_r424536380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +	version = "1.1.0";
> +
> +	src = fetchFromGitHub {
> +		owner = "horizon-eda";
> +		repo = "horizon";
> +		rev = "v${version}";
> +		sha256 = "1p8msmpxr5m2037yri3ml5h737n6cdgz2g817805z9kgilxdc56a";
> +	};

New upstream release:
```diff
-	version = "1.1.0";
+  version = "1.1.1";
 
-	src = fetchFromGitHub {
-		owner = "horizon-eda";
-		repo = "horizon";
-		rev = "v${version}";
-		sha256 = "1p8msmpxr5m2037yri3ml5h737n6cdgz2g817805z9kgilxdc56a";
-	};
+  src = fetchFromGitHub {
+    owner = "horizon-eda";
+    repo = "horizon";
+    rev = "v${version}";
+    hash = "sha256-gfCD//eiW7zmvVSeIVWos34lOTHqef0k96i4lJ1EzSg=";
+  };
```
