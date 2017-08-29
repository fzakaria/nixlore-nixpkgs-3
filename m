From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Tue, 29 Aug 2017 13:43:11 +0000
Message-ID: <28589.rc135792475@nixpkgs.nixlore.dev>
In-Reply-To: <28589.rc135393910@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.rc135393910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135792475
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,139 @@ Additional information.
> [...]
> +      When sandbox builds are enabled, Nix will setup an isolated environment
> +      for each build process. It is used to remove further hidden dependencies
> +      set by the build environment to improve reproducibility. This includes
> +      access to the network during the build outside of
> +      <literal>fetch*</literal> functions and files outside the Nix store.
> +      Depending on the operating system access to other resources are blocked
> +      as well (ex. inter process communication is isolated on Linux); see <link
> +      xlink:href="https://nixos.org/nix/manual/#description-45">build-use-sandbox</link>

I don't think you can because these are in separate documents. This is linking the nix manual, but this is in the nixpkgs manual. Someone that knows docbook better than me can correct me if I'm wrong here.
