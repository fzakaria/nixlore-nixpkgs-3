From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:00:52 +0000
Message-ID: <83896.rc401728702@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401679935@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401679935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401728702
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -125,6 +125,71 @@
> [...]
> +    imagick
> +    exts.opcache
> +    exts.pdo_mysql
> +  ]; })
> +];</programlisting>
> +
> +       The default <literal>php</literal> attribute haven't lost any extensions by default though. It
> +       has added the <literal>opcache</literal> extension as an additional extension.

Fixed as well :-)
