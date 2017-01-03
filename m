From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-server-cli: init at 0.7.0
Date: Tue, 03 Jan 2017 23:15:16 +0000
Message-ID: <21616.rc94504145@nixpkgs.nixlore.dev>
In-Reply-To: <21616.patch.e208b3bcf258@nixpkgs.nixlore.dev>
References: <21616@nixpkgs.nixlore.dev> <21616.patch.e208b3bcf258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616#discussion_r94504145
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix b/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;
> +
> +  meta = with lib; {
> +    description = "A command line interface to interact with BitBucket Server (formerly Atlassian Stash)";
> +    homepage    = https://bitbucket.org/atlassian/bitbucket-server-cli;
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ jgertm ];

👍
