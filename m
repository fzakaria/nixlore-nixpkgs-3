From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 15 Jan 2017 18:39:38 +0000
Message-ID: <21243.rc96144627@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96144627
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -4,56 +4,53 @@
> [...]
> +<filename>default.nix</filename>, or a symlink to one of those. The expressions should follow
> +the syntax described in <xref linkend="sec-overlays-layout"/>.</para>
> 
> -<para>To install an overlay, using the last option.  Clone the repository of
> -the overlay, and add a symbolic link to it in the
> -<filename>~/.nixpkgs/overlays/</filename> directory.</para>
> +<para>The order of the overlay layers can influence the recipe of packages if multiple layers override
> +the same recipe. In the case where overlays are loaded from a directory, these are loaded in

`they are loaded`
