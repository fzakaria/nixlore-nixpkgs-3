From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Sun, 27 Aug 2017 05:20:22 +0000
Message-ID: <28589.rc135402957@nixpkgs.nixlore.dev>
In-Reply-To: <28589.rc135396259@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.rc135396259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135402957
X-GitHub-Login: Mic92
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

Are options ignored, when nix-daemon is used? Then we should probably not mention this at all. Otherwise people, will fall into the trap.
