From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 00:04:38 +0000
Message-ID: <85636.rc411774054@nixpkgs.nixlore.dev>
In-Reply-To: <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r411774054
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -137,4 +137,80 @@ self: super:
> [...]
> +     <para>
> +       This overlay uses Intel’s MKL library for both BLAS and LAPACK
> +       interfaces. Note that the same can be accomplished at runtime
> +       using <literal>LD_PRELOAD</literal> of libblas.so.3 and
> +       liblapack.so.3.
> +     </para>
> +   </section>
> + </section>

This is great, thank you!  Can you also update (or delete / forward reference to) the docs next to `numpy`?

https://github.com/NixOS/nixpkgs/blob/54792ee584931a34467d4fcbce829b441fa1400b/doc/languages-frameworks/python.section.md#how-to-use-intels-mkl-with-numpy-and-scipy
