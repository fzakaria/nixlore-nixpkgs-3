From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:45:29 +0000
Message-ID: <513841.rc3262386844@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.57a0e40ae9d1@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.57a0e40ae9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262386844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214529.TJTHBu1d5rksEPDOTbLhBKyp3QRpoqvyCAFDzXHlQDY@z>

> diff --git a/pkgs/by-name/to/tokenizers-cpp/package.nix b/pkgs/by-name/to/tokenizers-cpp/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    inherit tokenizers-c;
> +  };
> +
> +  meta = {
> +    description = "C++ wrapper for Hugging Face tokenizers with cross-platform support";
> +    homepage = "https://github.com/mlc-ai/tokenizers-cpp";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Why not adding yourself to the maintainers?
