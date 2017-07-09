From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Sun, 09 Jul 2017 08:05:44 +0000
Message-ID: <25274.rc126298656@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc126289990@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc126289990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r126298656
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -652,4 +652,34 @@ cp ${myEmacsConfig} $out/share/emacs/site-lisp/default.el
> 
>  </section>
> 
> +<section xml:id="sec-weechat">
> +<title>Weechat</title>
> +<para>
> +Weechat can currently be configured to include your choice of plugins.

Explicitly mentioning that this is an expression to install is more helpful, as some other packages are configured via nixpkgs config settings instead.
