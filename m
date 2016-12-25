From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 25 Dec 2016 08:46:31 +0000
Message-ID: <21243.rc93825659@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r93825659
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +<varname>NIXPKGS_OVERLAYS</varname>. This directory can contain symbolic
> +links to Nix expressions.
> +
> +  </listitem>
> +
> +  <listitem>
> +
> +    <para>As the directory located at

How does this option work with different users? Will only the overlay set of the user executing `nixos-rebuild` considered or will it always use root's?
