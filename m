From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell-hist: init at 0.1.0
Date: Sun, 12 May 2019 19:29:50 +0000
Message-ID: <61373.rc283150658@nixpkgs.nixlore.dev>
In-Reply-To: <61373.patch.30e58a38ce8a@nixpkgs.nixlore.dev>
References: <61373@nixpkgs.nixlore.dev> <61373.patch.30e58a38ce8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61373#discussion_r283150658
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shell-hist/default.nix b/pkgs/tools/misc/shell-hist/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0kc128xnnp1d56if70vfv0w3qnwhljhbnvzwwb7hfm3x2m0vqrqf";
> +  };
> +
> +  cargoSha256 = "1nqnkzwqk879qy1261g1gds668xz6islhzq7chzhilaqpmvf6039";
> +
> +  meta = with lib; {
> +    description = "Inspect your shell history ";
> +    homepage = https://github.com/jamesmunns/shell-hist;

unquoted urls will probably be deprecated soon. https://github.com/NixOS/rfcs/pull/45
