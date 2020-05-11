From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 11 May 2020 14:07:13 +0000
Message-ID: <85567.rc423065383@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc423061861@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc423061861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423065383
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -235,7 +235,20 @@ php.override {
>         Be aware that backwards state migrations are not supported by Deluge.
>       </para>
>     </listitem>
> -
> +   <listitem>
> +     <para>
> +       Now nginx web server started in sandbox mode. By default, write access to

Thanks, fixed.
