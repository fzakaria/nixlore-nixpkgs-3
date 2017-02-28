From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (this time with docs)
Date: Tue, 28 Feb 2017 10:12:45 +0000
Message-ID: <23130.rc103418989@nixpkgs.nixlore.dev>
In-Reply-To: <23130.rc103414710@nixpkgs.nixlore.dev>
References: <23130@nixpkgs.nixlore.dev> <23130.rc103414710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23130#discussion_r103418989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -4,83 +4,213 @@
> [...]
> -<filename>lib/licenses.nix</filename> of the nix package tree.</para>
> +<section xml:id="sec-allow-insecure">
> +  <title>
> +    Installing insecure packages
> +  </title>
> 
> +  <para>There are several ways to tweak how Nix handles a package
> +  which has been marked as unfree.</para>

That had been fixed: a50222b1a33
