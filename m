From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Mon, 30 Oct 2017 11:26:52 +0000
Message-ID: <30958.rc147676207@nixpkgs.nixlore.dev>
In-Reply-To: <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147676207
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -88,35 +88,37 @@ as <filename>overlays.nix</filename> and imported as the value of <literal>nixpk
> [...]
>    };
>  }
>  </programlisting>
> 
> -<para>The first argument (<varname>self</varname>) corresponds to the final package
> +<para>The first argument (<varname>final</varname>) corresponds to the resulting
> +package set after all the overlays are applied.
>  set. You should use this set for the dependencies of all packages specified in your

nit: "… applied. set. You …"
