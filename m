From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 02 Oct 2018 03:05:30 +0000
Message-ID: <46753.rc221814723@nixpkgs.nixlore.dev>
In-Reply-To: <46753.rc218339851@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.rc218339851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r221814723
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "7bbc030c2967e5d266a076c0a1a5ce4c21ae7b06";
> +    sha256 = "19xxfapvyskimpkg9g76rd9j4gcfikmpdx2mf599w1yzwcnx10s9";
> +  };
> +
> +  doCheck = true;
> +
> +  postPatch = ''
> +    sed -i -e '1,18d' -e '20d' -e 's/  BUILD=/BUILD=/' Makefile

@jtojnar  - Upstream accepted my PR.
I've updated to their latest version on github which was after my PR was applied.

Resolved?
