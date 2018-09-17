From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Mon, 17 Sep 2018 22:12:33 +0000
Message-ID: <46779.rc218244563@nixpkgs.nixlore.dev>
In-Reply-To: <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev> <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#discussion_r218244563
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -814,4 +814,46 @@ citrix_receiver.override {
> [...]
> +
> +   <para>
> +    IBus needs to be configured accordingly to activate <literal>typing-booster</literal>. The configuration
> +    depends on the desktop manager in use. For detailed instructions, please refer to the
> +    <link xlink:href="https://mike-fabian.github.io/ibus-typing-booster/documentation.html">upstream docs</link>.
> +   </para>
> +   <para>
> +    On NixOS you explicitly need to enable <literal>ibus</literal> with given engines

I would add a comma after “On NixOS” but again, it might not be necessary.
