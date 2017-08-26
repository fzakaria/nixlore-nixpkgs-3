From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Sat, 26 Aug 2017 18:14:15 +0000
Message-ID: <28589.rc135394189@nixpkgs.nixlore.dev>
In-Reply-To: <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135394189
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,139 @@ Additional information.
> [...]
> +      are asked to test builds with sandboxing enabled (see
> +      <literal>Tested using sandboxing</literal> in the pull request template)
> +      because in<link xlink:href="https://nixos.org/hydra/">https://nixos.org/hydra/</link>
> +      sandboxing is also used.
> +    </para>
> +    <para>
> +      Depending if you use NixOS or other platforms you can use one of the
> +      following methods to enable sandboxing:

what I forgot to add here is the following:
```diff
- following methods to enable sandboxing.
+ following methods to enable sandboxing <emphasis role="bold">before</emphasis> building the package.
```
