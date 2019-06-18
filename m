From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add update script to update srcDeps from WORKSPACE file
Date: Tue, 18 Jun 2019 15:04:45 +0000
Message-ID: <63077.rc294873981@nixpkgs.nixlore.dev>
In-Reply-To: <63077.rc293523615@nixpkgs.nixlore.dev>
References: <63077@nixpkgs.nixlore.dev> <63077.rc293523615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63077#discussion_r294873981
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/update-srcDeps.py b/pkgs/development/tools/build-managers/bazel/update-srcDeps.py
> @@ -0,0 +1,52 @@
> [...]
> +def new_local_repository(**kw): pass
> +def local_repository(**kw): pass
> +DOC_VERSIONS = []
> +def skydoc_repositories(**kw): pass
> +def rules_sass_dependencies(**kw): pass
> +def node_repositories(**kw): pass
> +def sass_repositories(**kw): pass
> +def register_execution_platforms(*args): pass

Fair enough, approved.
