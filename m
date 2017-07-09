From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-big-picture: init at 0.9.0
Date: Sun, 09 Jul 2017 19:24:13 +0000
Message-ID: <27206.rc126313159@nixpkgs.nixlore.dev>
In-Reply-To: <27206.rc126150764@nixpkgs.nixlore.dev>
References: <27206@nixpkgs.nixlore.dev> <27206.rc126150764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27206#discussion_r126313159
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +    src = fetchgit {
> +      url = "https://github.com/esc/${pname}.git";
> +      rev = "fbe3b9504e255da859067fd58e90d849d63e5381";
> +      sha256 = "1h283gzs4nx8lrarmr454zza52cilmnbdrqn1n33v3cn1rayl3c9";
> +    };
> +
> +  propagatedBuildInputs = [ git graphviz ];

Learned something new there. Thanks! Does the new update look better?
