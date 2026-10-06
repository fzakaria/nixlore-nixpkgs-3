From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Tue, 06 Oct 2026 12:36:53 +0000
Message-ID: <567590.rc4195308089@nixpkgs.nixlore.dev>
In-Reply-To: <567590.r5428213518@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.r5428213518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4195308089
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006123653.XpZfF5UQ3z-d1vHnIzmxzfNnP1pFKe3CqT1ch2vLVLE@z>

> diff --git a/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix b/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  buildInputs = [ darwin.libffi ];
> +
> +  nativeBuildInputs = [ darwin.DarwinTools ];
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we

Upstream seems to claim the issue 641 tries to fix has already been fixed? So why the patch here needed?
