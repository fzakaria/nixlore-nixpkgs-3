From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.overcommit: init at 0.46.0
Date: Sun, 20 Jan 2019 14:34:01 +0000
Message-ID: <54263.rc249281567@nixpkgs.nixlore.dev>
In-Reply-To: <54263.r194395324@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev> <54263.r194395324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263#discussion_r249281567
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/.bundle/config b/pkgs/applications/version-management/git-and-tools/overcommit/.bundle/config
> @@ -0,0 +1,3 @@
> +---
> +BUNDLE_PATH: "vendor/bundle"
> +BUNDLE_CACHE_ALL: "true"

Why do we need this file?
