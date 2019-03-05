From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 05 Mar 2019 10:23:15 +0000
Message-ID: <56411.rc262433610@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.841387671e50@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.841387671e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r262433610
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/ocitools.xml b/doc/functions/ocitools.xml
> @@ -0,0 +1,101 @@
> [...]
> + <section xml:id="ssec-pkgs-ociTools-buildContainer">
> +  <title>buildContainer</title>
> +
> +  <para>
> +   This function creates a simple OCI container that runs a single command
> +   inside of it. An OCI container consists of a <varname>conig.json</varname>
> +   and a rootfs directory. The provided command will provide all required
> +   dependencies from the nix-store in the container.

```suggestion
   dependencies from the nix store in the container.
```
