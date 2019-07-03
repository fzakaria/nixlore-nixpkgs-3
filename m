From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2019.01.20 -> 2019.07.01
Date: Wed, 03 Jul 2019 15:11:22 +0000
Message-ID: <64255.rc300012083@nixpkgs.nixlore.dev>
In-Reply-To: <64255@nixpkgs.nixlore.dev>
References: <64255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64255#discussion_r300012083
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/revert-uncaught-exceptions.patch b/pkgs/applications/editors/kakoune/revert-uncaught-exceptions.patch
> @@ -0,0 +1,56 @@
> +diff --git a/src/file.cc b/src/file.cc

Would be good to have this be `git-format-patch` output with the “this reverts commit…” bit intact.
