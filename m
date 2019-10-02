From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 02 Oct 2019 07:55:57 +0000
Message-ID: <70216.rc330413328@nixpkgs.nixlore.dev>
In-Reply-To: <70216.rc330388172@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev> <70216.rc330388172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#discussion_r330413328
X-GitHub-Login: talyz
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

Maybe not? It doesn't seem to be too poorly synced to me, but from what I've gathered, the only difference between them is that the `gitlab` repo has an `ee` directory which is removed from the tree when it's synced to `gitlab-foss`...
