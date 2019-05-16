From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 08:36:52 +0000
Message-ID: <61312.rc284596392@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284596392
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,151 @@
> [...]
> +      description = ''
> +        <literal>include.*</literal> and
> +        <literal>exclude.*</literal>
> +        directives for system backup.
> +        The default value excludes compressed
> +        formats from being recompressed by TSM.
> +        To disable the default value,
> +        you have to use <function>mkForce</function>.

Can't the user just pass an empty string?
