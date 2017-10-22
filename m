From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Sun, 22 Oct 2017 11:37:05 +0000
Message-ID: <27965.rc146128907@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.4bc58bdbd0cc@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.4bc58bdbd0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r146128907
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -23,30 +23,74 @@
> [...]
> +        <inlineequation><mathphrase>−2<superscript>n</superscript>/2</mathphrase>
> +        </inlineequation> to <inlineequation>
> +        <mathphrase>2<superscript>n</superscript>/2−1</mathphrase>
> +        </inlineequation>
> +        respectively (e.g. <literal>−128</literal> to <literal>127</literal>
> +        for 8 bits).
> +    </para></listitem>
> +  </varlistentry>

Would you mind breaking these out, and specifying exactly their min/max?
