From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:32:41 +0000
Message-ID: <555814.rc3891521948@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891521948
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831033241.yvA3_PTNW_-Wk6xQgn-RL-cV-oai8EAlsWV_qkVJRUc@z>

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  enableResourceMonitor ? true,
> +  t3code-cli,
> +}:
> +
> +let
> +  appName = "T3 Code (Alpha)";
> +  # `t3code-cli` builds `t3code-unwrapped` server-only; the desktop app
> +  # needs the desktop workspace output, so build a desktop-enabled copy.

the code is self explanatory, also the comment is like too repetitive
```suggestion
```
