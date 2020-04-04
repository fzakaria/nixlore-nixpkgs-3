From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 04 Apr 2020 18:26:17 +0000
Message-ID: <84146.rc403500867@nixpkgs.nixlore.dev>
In-Reply-To: <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev> <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#discussion_r403500867
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -108,77 +114,35 @@ in
> [...]
> +              as the content will end up in the world readable nix store.
> +            </para>
> +            <para>
> +              Using this option can result in systems which are not reproducible, working against
> +              the general Nix philosophy. You are advised to exercise caution when using this
> +              option, carefully weighing the pros and cons with respect to reproduciblity.
> +            </para>
> +          </warning>

:heart_eyes:
