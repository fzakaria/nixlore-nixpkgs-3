From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 16:44:57 +0000
Message-ID: <85636.rc412317571@nixpkgs.nixlore.dev>
In-Reply-To: <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r412317571
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -137,4 +137,118 @@ self: super:
>     Overlays are similar to other methods for customizing Nixpkgs, in particular the <literal>packageOverrides</literal> attribute described in <xref linkend="sec-modify-via-packageOverrides"/>. Indeed, <literal>packageOverrides</literal> acts as an overlay with only the <varname>super</varname> argument. It is therefore appropriate for basic use, but overlays are more powerful and easier to distribute.
>    </para>
>   </section>
> + <section xml:id="sec-overlays-alternatives">
> +   <title>Using overlays to configure alternatives</title>
> +   <para>
> +     Certain software has different implementations of the same

```suggestion
     Certain software packages have different implementations of the same
```
