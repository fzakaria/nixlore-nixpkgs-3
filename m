From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Git-Town Package
Date: Mon, 28 Jan 2019 22:09:43 +0000
Message-ID: <54732.rc251615484@nixpkgs.nixlore.dev>
In-Reply-To: <54732.rc251326892@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev> <54732.rc251326892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732#discussion_r251615484
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    buildFlagsArray = ''
> +    -ldflags=-X github.com/Originate/git-town/src/cmd.version=v${version} -X github.com/Originate/git-town/src/cmd.buildDate=nix
> +    '';
> +
> +    meta = {
> +      description = "Generic, high-level git support for git-flow workflows";
> +      homepage = http://www.git-town.com/;
> +      maintainers = [ "Originate" "allonsy" ];

Just a separate commit in this PR is fine.
