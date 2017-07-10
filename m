From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fame: init at 2.5.2
Date: Mon, 10 Jul 2017 08:27:41 +0000
Message-ID: <27145.rc126360866@nixpkgs.nixlore.dev>
In-Reply-To: <27145.patch.2836eeea7f09@nixpkgs.nixlore.dev>
References: <27145@nixpkgs.nixlore.dev> <27145.patch.2836eeea7f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27145#discussion_r126360866
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-fame/Gemfile b/pkgs/applications/version-management/git-and-tools/git-fame/Gemfile
> @@ -0,0 +1,4 @@
> +source 'https://rubygems.org'
> +
> +# Specify your gem's dependencies in git_fame.gemspec
> +gemspec

Something's missing here. It should be `gem "git_fame"`
