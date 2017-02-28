From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (this time with docs)
Date: Tue, 28 Feb 2017 09:52:21 +0000
Message-ID: <23130.rc103414710@nixpkgs.nixlore.dev>
In-Reply-To: <23130.patch.a9c875fc2e65@nixpkgs.nixlore.dev>
References: <23130@nixpkgs.nixlore.dev> <23130.patch.a9c875fc2e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23130#discussion_r103414710
X-GitHub-Login: basvandijk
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

"unfree" should probably be "insecure" here.
