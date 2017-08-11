From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Fri, 11 Aug 2017 14:01:31 +0000
Message-ID: <28072.rc132692309@nixpkgs.nixlore.dev>
In-Reply-To: <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r132692309
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -107,14 +107,28 @@ in
> [...]
> +      };
> +      example = { gst = "git status"; };
>        description = ''
>          An attribute set that maps aliases (the top level attribute names in
>          this option) to command strings or directly to build outputs. The
>          aliases are added to all users' shells.
> +
> +        <note><para>

You changed description, have you tried building manual?
