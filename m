From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Tue, 31 Oct 2017 16:33:31 +0000
Message-ID: <27965.rc148052801@nixpkgs.nixlore.dev>
In-Reply-To: <27965.rc146128907@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.rc146128907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r148052801
X-GitHub-Login: Profpatsch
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

Not sure if that’d improve the description, since those are based on byte-lengths anyway.
