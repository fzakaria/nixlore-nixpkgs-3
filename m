From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add Profpatsch to various paths
Date: Thu, 07 Sep 2017 06:18:13 +0000
Message-ID: <29061.rc137454083@nixpkgs.nixlore.dev>
In-Reply-To: <29061.patch.db7b5f3425ba@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev> <29061.patch.db7b5f3425ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061#discussion_r137454083
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -7,15 +7,26 @@
> [...]
> +pkgs/stdenv/	@Ericson2314
> +pkgs/build-support/cc-wrapper/	@Ericson2314
> +
> +# Libraries
> +lib/  @Profpatsch
> +
> +# Build-Support
> +pkgs/build-support  @Profpatsch

Last matching pattern counts, so this should go before my cc-wrapper one
