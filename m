From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 14:53:47 +0000
Message-ID: <83896.rc401678337@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.4ff523f691c2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.4ff523f691c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401678337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -125,6 +125,71 @@
>       documentation for instructions.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       Since this release we have an easy way to customize your PHP install to get a much smaller
> +       base PHP with only wanted extensions enabled. See following snippet to install a smaller PHP
> +       with <literal>imagick</literal>, <literal>opcache</literal> and <literal>pdo_mysql</literal>:

are these packages? extensions? I'm missing /what/ they are, before the `:`.
