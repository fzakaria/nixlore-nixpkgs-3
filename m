From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 21:20:08 +0000
Message-ID: <21243.rc96124857@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124857
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +symbolic links to Nix expressions.
> +
> +  </listitem>
> +
> +</orderedlist>
> +</para>
> +
> +<para>For the second and third option, the directory contains either

`..., the directory should contain Nix expressions defining the overlays. Each overlay can be a file, a directory containing a default.nix file, or a symlink to one of those. The expressions should follow the syntax described in ...`
