From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 04 May 2020 13:33:22 +0000
Message-ID: <85862.rc419438817@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc419324508@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc419324508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r419438817
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -271,6 +271,12 @@ php.override {
>  </programlisting>
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      Option <literal>services.nginx.stateDir</literal> removed. Nginx Logs directory moved to <literal>/var/log/nginx</literal>
> +      and nginx cache dir moved to <literal>/var/cache/nginx</literal>.

Thanks, fixed.
