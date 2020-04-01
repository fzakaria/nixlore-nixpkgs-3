From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 14:55:50 +0000
Message-ID: <83896.rc401679935@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.4ff523f691c2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.4ff523f691c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401679935
X-GitHub-Login: flokli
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

```suggestion
       The default <literal>php</literal> attribute hasn't lost any extensions -
       the <literal>opcache</literal> extension was added there.
```
