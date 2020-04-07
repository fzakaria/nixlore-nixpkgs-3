From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rs: init at 20200313
Date: Tue, 07 Apr 2020 03:31:28 +0000
Message-ID: <84546.rc404514958@nixpkgs.nixlore.dev>
In-Reply-To: <84546.patch.a2ebba328ef3@nixpkgs.nixlore.dev>
References: <84546@nixpkgs.nixlore.dev> <84546.patch.a2ebba328ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84546#discussion_r404514958
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rs/default.nix b/pkgs/tools/text/rs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.unix;
> +  };
> +
> +  passthru = {
> +    shellPath = "/bin/mksh";
> +  };

```suggestion
```
