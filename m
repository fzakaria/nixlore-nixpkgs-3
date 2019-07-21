From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Sun, 21 Jul 2019 10:54:38 +0000
Message-ID: <34402.rc305611999@nixpkgs.nixlore.dev>
In-Reply-To: <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev> <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#discussion_r305611999
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    listenOptions =
> +      mkOption {
> +      type = types.listOf types.str;
> +      default = ["/run/containerd/containerd.sock"];
> +      description =
> +      ''
> +        A list of unix and tcp containerd should listen to. The format follows

A list of unix and tcp what? Sockets?

```suggestion
        A list of unix and TCP sockets containerd should listen to. The format follows
```
