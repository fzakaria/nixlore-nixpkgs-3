From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-changelog-generator: init at v1.14.3
Date: Sat, 15 Dec 2018 10:51:29 +0000
Message-ID: <52176.rc241945801@nixpkgs.nixlore.dev>
In-Reply-To: <52176.patch.82d9c2b093e6@nixpkgs.nixlore.dev>
References: <52176@nixpkgs.nixlore.dev> <52176.patch.82d9c2b093e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52176#discussion_r241945801
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-changelog-generator/Gemfile b/pkgs/development/tools/github-changelog-generator/Gemfile
> @@ -0,0 +1,4 @@
> +# frozen_string_literal: true
> +source "https://rubygems.org"
> +
> +gem "github_changelog_generator", git: "https://github.com/github-changelog-generator/github-changelog-generator/", ref: "v1.14.3"

Why not just use the version from RubyGems?
