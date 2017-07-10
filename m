From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fame: init at 2.5.2
Date: Mon, 10 Jul 2017 08:25:48 +0000
Message-ID: <27145.rc126360510@nixpkgs.nixlore.dev>
In-Reply-To: <27145.patch.2836eeea7f09@nixpkgs.nixlore.dev>
References: <27145@nixpkgs.nixlore.dev> <27145.patch.2836eeea7f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27145#discussion_r126360510
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-fame/gemset.nix b/pkgs/applications/version-management/git-and-tools/git-fame/gemset.nix
> @@ -0,0 +1,197 @@
> [...]
> +  };
> +  git_fame = {
> +    source = {
> +      fetchSubmodules = false;
> +      rev = "64748dfb18b0a892e8b01483a5ebc5282c594a5d";
> +      sha256 = "1vmhnmwp5l5d1k7syfn6p2nlqa59schkzzlk7xk2khzc5xzq18zf";
> +      type = "git";
> +      url = "git://github.com/oleander/git-fame-rb.git";

What is the reason to use a git version, is release v2.5.2 too old?
