From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 16:38:56 +0000
Message-ID: <80451.rc380793332@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380793332
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +  <para>
> +   All of Pantheon is working in NixOS and the applications should be available, aside from a few
> +   <link xlink:href="https://github.com/NixOS/nixpkgs/issues/58161">exceptions</link>.
> +   To enable Pantheon, set
> +<programlisting>
> +<xref linkend="opt-services.xserver.desktopManager.pantheon.enable"/> = true;
> +</programlisting>
> +   This automatically enables LightDM and Pantheon's LightDM Greeter. If you'd like to disable this, set

```suggestion
   This automatically enables LightDM and Pantheon's LightDM greeter. If you'd like to disable this, set
```
