From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Sat, 12 Aug 2017 11:11:53 +0000
Message-ID: <28072.rc132815916@nixpkgs.nixlore.dev>
In-Reply-To: <28072.rc132692309@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.rc132692309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r132815916
X-GitHub-Login: TomSmeets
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

@danbst
Yes I have build the manual, and everything looks good.
However, I couldn't find any documentation on the available tags.
I used existing options as a reference.
