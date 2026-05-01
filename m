From: "suree33" <suree33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Fri, 01 May 2026 09:24:50 +0000
Message-ID: <504436.rc3172732847@nixpkgs.nixlore.dev>
In-Reply-To: <504436.rc3138378482@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.rc3138378482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3172732847
X-GitHub-Login: suree33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260501092450.o7DvHmHQVRX2rjimnHyx11W01ZzKaE36twwCCg4N_4I@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "Suree33";
> +    repo = "gh-pr-todo";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-F1gPI2Qoebm3GdtsV4JyZqBQyJtjgNWV1IjA5RzK04s=";
> +  };
> +
> +  vendorHash = "sha256-a+WKEWXC917SAOuOM6bGZuGHkvbwehNbo1tjhsjoAhE=";
> +

Thank you! I was just about to look into the CI failure when I saw this comment.
