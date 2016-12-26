From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Mon, 26 Dec 2016 18:22:08 +0000
Message-ID: <21243.rc93880212@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc93877153@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc93877153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r93880212
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +    functions, which would be describe in <xref linkend="sec-overlays-layout"/>.</para>
> +
> +  </listitem>
> +
> +  <listitem>
> +
> +    <para>As a directory pointed by the environment variable named
> +<varname>NIXPKGS_OVERLAYS</varname>. This directory can contain symbolic

For the moment no, I think this would be a nice addition in a future patch.

I also think being able to pull a Nix expression from a trusted remote (such as `https://my.company/overlay.nix`) would also be interesting.
