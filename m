From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wang-fonts: init at 1.3.0
Date: Thu, 17 Dec 2026 12:31:11 +0000
Message-ID: <600243.rc4962159971@nixpkgs.nixlore.dev>
In-Reply-To: <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
References: <600243@nixpkgs.nixlore.dev> <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600243#discussion_r4962159971
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wang-fonts/package.nix b/pkgs/by-name/wa/wang-fonts/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "1.3.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  outputs = [
> +    "out"
> +  ];

Note: output was necessary here, but that a bit nit
