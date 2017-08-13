From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixpkgs manual: expand documentation for overlays
Date: Sun, 13 Aug 2017 13:15:37 +0000
Message-ID: <28082.rc132841992@nixpkgs.nixlore.dev>
In-Reply-To: <28082.patch.22517083f796@nixpkgs.nixlore.dev>
References: <28082@nixpkgs.nixlore.dev> <28082.patch.22517083f796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28082#discussion_r132841992
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -8,59 +8,62 @@
> [...]
>  </para>
> 
> -<para>For the second and third options, the directory should contain Nix expressions defining the
> -overlays. Each overlay can be a file, a directory containing a
> -<filename>default.nix</filename>, or a symlink to one of those. The expressions should follow
> -the syntax described in <xref linkend="sec-overlays-layout"/>.</para>
> +<para>For the second and third options overlays can be provided as files,
> +directories containing a <filename>default.nix</filename>, or symlinks to one of those.</para>

nit: For the second and third options*,* overlays are registered in the given directory as files, directories containing …
