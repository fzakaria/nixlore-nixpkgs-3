From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 19 May 2026 21:54:54 +0000
Message-ID: <513841.rc3269881486@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3262386844@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3262386844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3269881486
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519215454.GQgt-v96sMDMayVOXRg5L2vw1kM-jL4m5ARX5nNfZ10@z>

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

While I think the tool is cool and I want it to be available on Nix, I'm not exactly interested enough in it to know when there's new versions and keep it up to date. Also I've had a previous pull request (for a different package) get stuck in limbo, which included adding myself to maintainers/maintainer-list.nix, which could make things messy.
