From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Thu, 11 Jun 2020 07:02:48 +0000
Message-ID: <85776.rc438582374@nixpkgs.nixlore.dev>
In-Reply-To: <85776.rc429536230@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.rc429536230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r438582374
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchFromGitHub
> +, faust2lv2
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "fverb";
> +  # no release yet:
> +  version = "unstable-2020-04-04";

Thanks for explaining.

> It's likely that all of the options will work for these packages. 

No, that is not the case, for example this package did not work with the first option you listed.

> I don't know why is that, but it's a bit common to do that.

Not sure if I understand. You mean you don't know why some packages do and some don't need PREFIX to be set manually?
Yeah, that *is* common, and I don't get it.
