From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 16:48:44 +0000
Message-ID: <85636.rc412320581@nixpkgs.nixlore.dev>
In-Reply-To: <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r412320581
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -137,4 +137,118 @@ self: super:
> [...]
> +     <para>
> +       Introduced in <link
> +       xlink:href="https://github.com/NixOS/nixpkgs/pull/83888">PR
> +       #83888</link>, we are able to override the ‘blas’ and ‘lapack’
> +       packages to use different implementations, through the
> +       ‘blasProvider’ and ‘lapackProvider’ argument. This can be used
> +       to select a different provider. For example, an overlay can be
> +       created that looks like:

```suggestion
       created to use Intel MKL that looks like:
```
