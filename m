From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 02 Oct 2019 06:30:04 +0000
Message-ID: <70216.rc330388172@nixpkgs.nixlore.dev>
In-Reply-To: <70216.patch.9be76d0b6a08@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev> <70216.patch.9be76d0b6a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#discussion_r330388172
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
> @@ -1,32 +1,32 @@
> [...]
> +    "version": "12.3.2",
> +    "repo_hash": "1dbxdn2j2y5kzv5qbvpfc0xcpqhgv0ah0wikq33ks0mwavxxzp99",
> +    "deb_hash": "1qzh6kn84aiw8dhk8gh0kshv0hq0kvvplfy56d2p6iib51m315s7",
> +    "deb_url": "https://packages.gitlab.com/gitlab/gitlab-ce/packages/debian/stretch/gitlab-ce_12.3.2-ce.0_amd64.deb/download.deb",
>      "owner": "gitlab-org",
> -    "repo": "gitlab-ce",
> -    "rev": "v12.1.6",
> +    "repo": "gitlab-foss",

Do we really want to keep separate attrsets? It seems like `gitlab-foss` is just a poorly-synced version of the `gitlab` repo these days...
