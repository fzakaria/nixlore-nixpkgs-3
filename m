From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 21:18:06 +0000
Message-ID: <585652.rc4936939487@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.7bafd37dddc6@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.7bafd37dddc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4936939487
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215211806.Ht-jmeDETy6VetT1DtmBFKnHyWcbefrx_2-zPnko1jE@z>

> diff --git a/pkgs/by-name/no/nori/common.nix b/pkgs/by-name/no/nori/common.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "uniffi-0.32.1" = "sha256-oPc1F6sVQvDOp6fhOvYG96gbSDef1RlF0JgRk8eRTbA=";
> +    };
> +  };
> +}

Second common file
