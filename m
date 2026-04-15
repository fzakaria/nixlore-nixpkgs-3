From: "suree33" <suree33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Wed, 15 Apr 2026 12:59:58 +0000
Message-ID: <504436.rc3086626782@nixpkgs.nixlore.dev>
In-Reply-To: <504436.rc3082282584@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.rc3082282584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3086626782
X-GitHub-Login: suree33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260415125958.hDpSlJJ8cGNsZZOezl6nYzj0K-PBngazTbX29qvlLHk@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-a+WKEWXC917SAOuOM6bGZuGHkvbwehNbo1tjhsjoAhE=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GitHub CLI extension to extract TODO comments from pull request diffs";
> +    homepage = "https://github.com/Suree33/gh-pr-todo";
> +    changelog = "https://github.com/Suree33/gh-pr-todo/releases/tag/v${finalAttrs.version}";

Fixed it. Thank you.
