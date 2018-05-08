From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package: git-secrets
Date: Tue, 08 May 2018 21:09:21 +0000
Message-ID: <39990.rc186868509@nixpkgs.nixlore.dev>
In-Reply-To: <39990.patch.ee270fe647e2@nixpkgs.nixlore.dev>
References: <39990@nixpkgs.nixlore.dev> <39990.patch.ee270fe647e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39990#discussion_r186868509
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix b/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    # TODO: see above note on rst2man.py
> +    # mkdir $out/share
> +    # cp -r man $out/share
> +  '';
> +
> +  meta = {
> +    description = "Prevents you from committing passwords and other sensitive information to a git repository";
> +    homepage = https://github.com/awslabs/git-secretshttps://github.com/awslabs/git-secrets;

This homepage URL seems incorrect.
