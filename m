From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Tue, 29 Aug 2017 13:45:02 +0000
Message-ID: <28589.rc135792978@nixpkgs.nixlore.dev>
In-Reply-To: <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135792978
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,134 @@ Additional information.
> [...]
> +      for each build process. It is used to remove further hidden dependencies
> +      set by the build environment to improve reproducibility. This includes
> +      access to the network during the build outside of
> +      <literal>fetch*</literal> functions and files outside the Nix store.
> +      Depending on the operating system access to other resources are blocked
> +      as well (ex. inter process communication is isolated on Linux); see <link
> +      xlink:href="https://nixos.org/nix/manual/#description-45">build-use-sandbox</link>
> +      in nix manual for details.

nix -> Nix
