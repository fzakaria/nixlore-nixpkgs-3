From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Wed, 27 Oct 2021 08:31:05 +0000
Message-ID: <82609.rc737231386@nixpkgs.nixlore.dev>
In-Reply-To: <82609.r790315255@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev> <82609.r790315255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#discussion_r737231386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      openrazer-daemon
> +      requests
> +      ibus
> +      usbutils
> +      pyqt5
> +    ];
> +
> +    nativePropagatedBuildInputs = [

```suggestion
    propagatedNativeBuildInputs = [
```
