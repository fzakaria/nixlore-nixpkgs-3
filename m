From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:42:56 +0000
Message-ID: <22789.rc449947245@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.a09e9956de54@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.a09e9956de54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449947245
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/ipa-client-install b/pkgs/os-specific/linux/freeipa/ipa-client-install
> @@ -0,0 +1,5 @@
> +#!/bin/sh
> +
> +echo "ipa-client-install is not available on NixOS. Please see services.ipa.client, instead."

```suggestion
echo "ipa-client-install is not available on NixOS. Please see services.ipa.client instead."
```
