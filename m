From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotab: init at 0.0.5
Date: Tue, 19 Nov 2019 21:34:54 +0000
Message-ID: <73777.rc348180426@nixpkgs.nixlore.dev>
In-Reply-To: <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
References: <73777@nixpkgs.nixlore.dev> <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73777#discussion_r348180426
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brotab/default.nix b/pkgs/tools/misc/brotab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    psutil
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/balta2ar/brotab";
> +    description = "Control your browser's tabs from the command line";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ doronbehar ];

```suggestion
    maintainers = with maintainers; [ doronbehar ];
```
