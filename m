From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:23:57 +0000
Message-ID: <21243.rc96123717@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96123717
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -96,6 +98,32 @@ following incompatible changes:</para>
> [...]
> +<programlisting>
> +  let
> +    pkgs = import &lt;nixpkgs&gt {};
> +  in
> +    pkgs.overridePackages (self: super: ...)
> +</programlisting>
> +
> +    Should be replaced by:

nit: don't capitalize, use `should`
