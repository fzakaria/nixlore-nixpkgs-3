From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 02:16:10 +0000
Message-ID: <513841.rc3524177133@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3262386844@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3262386844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524177133
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705021610.n_gOrzRPLFwIrQFry4r0a3vJSnnj5XjlAh8vw9rnL20@z>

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

@GaetanLepage Fair enough, I've added myself as a maintainer.

@Aleksanaa since you had a draft packaging the same application, would you like to be added as a maintainer as well?
