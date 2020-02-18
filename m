From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 16:56:22 +0000
Message-ID: <80451.rc380804562@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380804562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +  <variablelist>
> +
> +   <varlistentry xml:id="sec-pantheon-faq-messed-up-theme">
> +    <term>I've switched from a different desktop and Pantheon's theming looks messed up?</term>
> +    <listitem>
> +     <para>
> +      Open Switchboard and go to: Administration -&gt; About -&gt; Restore Default Settings -&gt; Restore Settings.
> +      This will reset any DConf settings to their Pantheon defaults. Note this could reset certain GNOME specific

```suggestion
      This will reset any dconf settings to their Pantheon defaults. Note this could reset certain GNOME specific
```
