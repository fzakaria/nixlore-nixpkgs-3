From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 21:22:05 +0000
Message-ID: <21243.rc96124884@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124884
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +
> +<para>For the second and third option, the directory contains either
> +directories providing a default.nix expression, or files, or symbolic links
> +to the entry Nix expression of the overlay.  These Nix expressions are
> +following the syntax described in <xref
> +linkend="sec-overlays-layout"/>.</para>
> +
> +<para>To install an overlay, using the last option.  Clone the repository of

grammar: `To install an overlay using the last option, you can clone the overlay's repository and add a symbolic link to it in the ...`
