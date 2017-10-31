From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Tue, 31 Oct 2017 09:55:13 +0000
Message-ID: <30958.rc147938851@nixpkgs.nixlore.dev>
In-Reply-To: <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147938851
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -88,35 +88,37 @@ as <filename>overlays.nix</filename> and imported as the value of <literal>nixpk
> [...]
> +used in the <varname>boost</varname> override.</para>
> 
> -<para>The second argument (<varname>super</varname>)
> -corresponds to the result of the evaluation of the previous stages of
> +<para>The second argument (<varname>previous</varname>)
> +corresponds to the the evaluation of <literal>Nixpkgs</literal> with the
> +overlays applied prior to the application of the current overlay.
>  Nixpkgs. It does not contain any of the packages added by the current

nit: […] current overlay. Nixpkgs. It does […]
