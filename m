From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 17:00:06 +0000
Message-ID: <80451.rc380806829@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380806829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +   </varlistentry>
> +
> +   <varlistentry xml:id="sec-pantheon-faq-appcenter">
> +    <term>Does Appcenter work, or is it available?</term>
> +    <listitem>
> +     <para>
> +      Appcenter has been available since 20.03, but it is of little use. This is because there's no functioning Packagekit
> +      backend for Nix 2.0. In the near future you will be able to install Flatpak applications from Appcenter on NixOS.

```suggestion
      backend for Nix 2.0. In the near future you will be able to install Flatpak applications from AppCenter on NixOS.
```
