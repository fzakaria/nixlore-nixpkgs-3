From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 16:47:05 +0000
Message-ID: <80451.rc380798576@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380798576
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +      This will reset any DConf settings to their Pantheon defaults. Note this could reset certain GNOME specific
> +      preferences if that desktop was used prior.
> +     </para>
> +    </listitem>
> +   </varlistentry>
> +
> +   <varlistentry xml:id="sec-pantheon-faq-slow-shutdown">
> +    <term>Using Pantheon sometimes makes my shutdow take a long time?</term>

```suggestion
    <term>Using Pantheon sometimes makes my shutdown take a long time</term>
```
