From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Wed, 19 Sep 2018 13:23:54 +0000
Message-ID: <46779.rc218800818@nixpkgs.nixlore.dev>
In-Reply-To: <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev> <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#discussion_r218800818
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -814,4 +814,64 @@ citrix_receiver.override {
> [...]
> +    ibus.engines = with pkgs.ibus-engines; [ typing-booster ];
> +  };
> +}</programlisting>
> +   </para>
> +  </section>
> +
> +  <section xml:id="sec-ibus-typing-booster-customize-hunspell">
> +   <title>Use custom hunspell dictionaries</title>

`s/Use/Using/`
