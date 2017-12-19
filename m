From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: Add me, @Ericson2314, to a few things please
Date: Tue, 19 Dec 2017 00:02:41 +0000
Message-ID: <32827.rc157634069@nixpkgs.nixlore.dev>
In-Reply-To: <32827.patch.cada00bc4982@nixpkgs.nixlore.dev>
References: <32827@nixpkgs.nixlore.dev> <32827.patch.cada00bc4982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32827#discussion_r157634069
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -10,18 +10,19 @@
> [...]
>  
> -# Boostraping and core infra
> -/pkgs/stdenv                    @edolstra
> -/pkgs/build-support/cc-wrapper  @edolstra
> -
>  # Libraries
>  /lib                        @edolstra @nbp
> +/lib/systems                @edolstra @nbp @ericson2314

I overhauled this thing, a lot of stuff there is mainly needed for cross work / less obvious what it is used for outside of that. I'd also "nominate" @dezgeg to be an owner.
