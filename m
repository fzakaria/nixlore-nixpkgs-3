From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:14:38 +0000
Message-ID: <75389.rc355737266@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355737266
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -1,9 +1,9 @@
>  # This module declares the options to define a *display manager*, the
> -# program responsible for handling X logins (such as LightDM, GDM, or SDDM).
> -# The display manager allows the user to select a *session
> -# type*. When the user logs in, the display manager starts the
> +# program responsible for handling X logins (such as xdm, gdb, or

```suggestion
# program responsible for handling X logins (such as LightDM, GDM, SDDM, or
```
