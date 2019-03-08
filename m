From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-git-prompt: switch to a new fork.
Date: Fri, 08 Mar 2019 21:16:31 +0000
Message-ID: <56996.rc263932677@nixpkgs.nixlore.dev>
In-Reply-To: <56996.rc263867019@nixpkgs.nixlore.dev>
References: <56996@nixpkgs.nixlore.dev> <56996.rc263867019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56996#discussion_r263932677
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-git-prompt/default.nix b/pkgs/shells/zsh/zsh-git-prompt/default.nix
> @@ -38,9 +38,9 @@ haskellPackages.callPackage
> [...]
>       version = "0.5";
>       src = fetchgit {
> -       url = "https://github.com/olivierverdier/zsh-git-prompt.git";
> -       rev = "0a6c8b610e799040b612db8888945f502a2ddd9d";
> -       sha256 = "19x1gf1r6l7r6i7vhhsgzcbdlnr648jx8j84nk2zv1b8igh205hw";
> +       url = "https://github.com/starcraftman/zsh-git-prompt.git";
> +       rev = "11b83ba3b85d14c66cf2ab79faefab6d838da28e";
> +       sha256 = "04aylsjfb03ckw219plkzpyiq4j9g66bjxa5pa56h1p7df6pjssb";

Done!

I also changed the version to reflect the fact that the fork hasn't actually released a 0.5 version yet (see https://github.com/starcraftman/zsh-git-prompt/issues/38)
