From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 16:57:46 +0000
Message-ID: <80451.rc380805399@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380805399
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +   </varlistentry>
> +
> +   <varlistentry xml:id="sec-pantheon-faq-slow-shutdown">
> +    <term>Using Pantheon sometimes makes my shutdow take a long time?</term>
> +
> +    <listitem>
> +     <para>
> +      It's currently undetermined what process/s fight with Systemd during shutdown, there's many reports.

```suggestion
      We have not yet determined what processes fight with systemd during shutdown, there are many reports.
```
