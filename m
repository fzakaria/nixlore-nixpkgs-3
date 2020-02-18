From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 16:45:42 +0000
Message-ID: <80451.rc380797713@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380797713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +
> +  <title>Wingpanel and Switchboard plugins</title>
> +
> +  <para>
> +   Wingpanel and Switchboard work differently than they do in other distributions, as far as using plugins.
> +   You cannot install a plugin globally (like with environment.systemPackages) to start using it.
> +
> +   You instead should be using the following options:

```suggestion
   Instead, you should be using the following options:
```

```suggestion
   You should instead be using the following options:
```
