From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs.extend for adding overlays
Date: Thu, 18 Oct 2018 09:49:58 +0000
Message-ID: <47430.rc226240627@nixpkgs.nixlore.dev>
In-Reply-To: <47430.patch.3c2ae189c2af@nixpkgs.nixlore.dev>
References: <47430@nixpkgs.nixlore.dev> <47430.patch.3c2ae189c2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47430#discussion_r226240627
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -30,10 +30,16 @@
> [...]
>       <para>
> -      This can be passed explicitly when importing nipxkgs, for example
> +      This can be passed explicitly when importing nixpkgs, for example
>        <literal>import &lt;nixpkgs> { overlays = [ overlay1 overlay2 ];
>        }</literal>.
>       </para>
> +     <para>
> +      Further overlays can be added by calling the

nit: I think this deserve its own listitem, instead of being a note on one way to install overlays.
