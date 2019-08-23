From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Fri, 23 Aug 2019 15:12:22 +0000
Message-ID: <65362.rc317178537@nixpkgs.nixlore.dev>
In-Reply-To: <65362.patch.301eb1a494c3@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev> <65362.patch.301eb1a494c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#discussion_r317178537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libpeas
> +    libxml2
> +  ];
> +
> +  checkInputs = [
> +    dbus
> +    xvfb_run
> +    xlibs.xauth

```suggestion
    xorg.xauth
```
