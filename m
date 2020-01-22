From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.0.0
Date: Wed, 22 Jan 2020 08:42:07 +0000
Message-ID: <76539.rc369428433@nixpkgs.nixlore.dev>
In-Reply-To: <76539.patch.acf33a36fbc7@nixpkgs.nixlore.dev>
References: <76539@nixpkgs.nixlore.dev> <76539.patch.acf33a36fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76539#discussion_r369428433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grex/default.nix b/pkgs/tools/text/grex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "1l6vwdib0wxag8hvsjhqmy2n0ri15qf9drnimppcg3qcpz3mlga0";
> +
> +  meta = with lib; {
> +    description = "Generate regular expressions from user-provided test cases";
> +    homepage = "https://github.com/pemistahl/grex";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ filalex77 ];
> +    platforms = platforms.all;

just inherit platforms from buildRustPackage, otherwise LGTM
```suggestion
```
