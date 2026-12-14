From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 00:29:33 +0000
Message-ID: <602133.rc4907121206@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4907121206
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214002933.FGFjDtfSM4McEsREsd6y_rhgiGNte-3W6Easdxj49Lc@z>

> diff --git a/pkgs/by-name/op/optee-test/package.nix b/pkgs/by-name/op/optee-test/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    homepage = "https://github.com/OP-TEE/optee_test";
> +    changelog = "https://github.com/OP-TEE/optee_test/releases/tag/${finalAttrs.version}";
> +    license = [
> +      lib.licenses.gpl2Only
> +      lib.licenses.bsd2
> +    ];
> +    maintainers = [
> +      lib.maintainers.jmbaur

@jmbaur I added you as well. Is it ok that I add myself as a secondary maintainer to all packages (I'm working with OP-TEE projects on my job btw)?
