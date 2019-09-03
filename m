From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Tue, 03 Sep 2019 17:21:19 +0000
Message-ID: <56255.rc320387161@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320367857@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320367857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320387161
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -162,6 +162,18 @@
>        which is linked to <literal>fr-toutesvariantes.{aff,dic}</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The nginx web server previously started its master process as root
> +     privileged, then ran worker processes as a less privileged identity. This

Thanks, fixed.
