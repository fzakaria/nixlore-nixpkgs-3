From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Mon, 17 Sep 2018 22:06:04 +0000
Message-ID: <46779.rc218243167@nixpkgs.nixlore.dev>
In-Reply-To: <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev> <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#discussion_r218243167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -814,4 +814,46 @@ citrix_receiver.override {
> [...]
>   </section>
> + <section xml:id="sec-ibus-typing-booster">
> +  <title>ibus-engines.typing-booster</title>
> +
> +  <para>This package is an ibus-based completion method to speedup typing.</para>
> +
> +  <section xml:id="sec-ibus-typing-booster-activate">
> +   <title>Activate engine</title>

Try using “Activating the engine” or “Enabling the engine”, imperative form does not really suit titles.
