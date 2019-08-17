From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: init at 0.15.7
Date: Sat, 17 Aug 2019 15:00:08 +0000
Message-ID: <66758.rc314949736@nixpkgs.nixlore.dev>
In-Reply-To: <66758.patch.e2ccf2aa28bd@nixpkgs.nixlore.dev>
References: <66758@nixpkgs.nixlore.dev> <66758.patch.e2ccf2aa28bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66758#discussion_r314949736
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +  #   sha256 = sha256Js;
> +  # };
> +  # wasm = fetchDist {
> +  #   file = "tree-sitter.wasm";
> +  #   sha256 = sha256Wasm;
> +  # };
> +
> +  # print all the grammar names mentioned in the fetch-fixtures script

please move, for clarity, the parts related to updating the grammar into a separate `.nix` file.
