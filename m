From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 21:08:07 +0000
Message-ID: <21243.rc96124637@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124637
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +    the <varname>overlays</varname> attribute argument can be set to a list of
> +    functions, which would be describe in <xref linkend="sec-overlays-layout"/>.</para>
> +
> +  </listitem>
> +
> +  <listitem>
> +
> +    <para>As a directory pointed by the environment variable named

`In the directory pointed to by the environment variable <varname>NIXPKGS_OVERLAYS</varname>.`
