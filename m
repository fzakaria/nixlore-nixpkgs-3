From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Wed, 25 Feb 2026 23:33:23 +0000
Message-ID: <490242.rc2856028434@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#discussion_r2856028434
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260225233323.VXv_aIP9bG-97f77aTuWBh0avPU-4zPUApaCIVSYLtE@z>

> diff --git a/pkgs/by-name/to/torch-mlir/package.nix b/pkgs/by-name/to/torch-mlir/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    hash = "sha256-o1HG5JuKRMEnl2PrEu5KQi4iqBe0Doh1SET2W/OjGoI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    pkg-config
> +    git

gitMinimal should work too
