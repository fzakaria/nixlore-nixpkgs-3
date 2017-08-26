From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Sat, 26 Aug 2017 19:47:23 +0000
Message-ID: <28589.rc135396259@nixpkgs.nixlore.dev>
In-Reply-To: <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135396259
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,139 @@ Additional information.
> [...]
> +    </para>
> +    <para>
> +      Depending if you use NixOS or other platforms you can use one of the
> +      following methods to enable sandboxing:
> +      <itemizedlist>
> +        <listitem>
> +          <para><emphasis role="bold">Enable sandboxing for single build</emphasis>:
> +            <screen>nix-shell -I nixpkgs=/path/to/nixpkgs --option build-use-sandbox true -p hello</screen>

The way this is worded gives the impression that an ordinary user can control sandbox usage even if they are using the Nix daemon.
