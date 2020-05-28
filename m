From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-neb: Init at unstable-2020-04-09
Date: Thu, 28 May 2020 18:16:58 +0000
Message-ID: <87854.rc432030808@nixpkgs.nixlore.dev>
In-Reply-To: <87854.patch.766c3374454f@nixpkgs.nixlore.dev>
References: <87854@nixpkgs.nixlore.dev> <87854.patch.766c3374454f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87854#discussion_r432030808
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/go-neb/default.nix b/pkgs/applications/networking/instant-messengers/go-neb/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "1k3980yf6zl00dkd1djwhm2f9nnffzrsbs3kq3alpw2gm0aln739";
> +
> +  meta = with lib; {
> +    description = "Extensible matrix bot written in Go";
> +    homepage = "https://github.com/matrix-org/go-neb";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ hexa maralorn ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

It's already set to this value:
https://github.com/NixOS/nixpkgs/blob/765e5e5128c49026a798e85eba9e58b04440e577/pkgs/development/compilers/go/1.14.nix#L242
