From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add Profpatsch to various paths
Date: Thu, 07 Sep 2017 14:22:11 +0000
Message-ID: <29061.rc137552835@nixpkgs.nixlore.dev>
In-Reply-To: <29061.rc137454083@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev> <29061.rc137454083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061#discussion_r137552835
X-GitHub-Login: Profpatsch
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

Ah, sorry. Will fix in a new Pr.
