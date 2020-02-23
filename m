From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legit: init at 1.2.0
Date: Sun, 23 Feb 2020 17:15:08 +0000
Message-ID: <75129.rc383022123@nixpkgs.nixlore.dev>
In-Reply-To: <75129.patch.e964450670ec@nixpkgs.nixlore.dev>
References: <75129@nixpkgs.nixlore.dev> <75129.patch.e964450670ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75129#discussion_r383022123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/legit/default.nix b/pkgs/applications/version-management/git-and-tools/legit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    click
> +    clint
> +    crayons
> +    GitPython
> +    six
> +  ];
> +
> +  # Unpin dependency versions.

Are you sure this wouldn't cause breakage? Usually there's a reason upstream pins versions, if you have tested and you think there shouldn't be a reason to pin versions, talk with upstream about it.
