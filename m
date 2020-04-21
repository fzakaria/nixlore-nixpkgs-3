From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 16:46:26 +0000
Message-ID: <85636.rc412318630@nixpkgs.nixlore.dev>
In-Reply-To: <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r412318630
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -137,4 +137,118 @@ self: super:
> [...]
> +     <itemizedlist>
> +       <listitem>
> +         <para>
> +           <link xlink:href="https://www.openblas.net/">OpenBLAS</link>
> +         </para>
> +         <para>
> +           The Nixpkgs attribute is <literal>openblas</literal> for
> +           ILP64 and <literal>openblasCompat</literal> for LP64. This

define ILP64/LP64 here? It's defined lower.
