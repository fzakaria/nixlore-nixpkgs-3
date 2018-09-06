From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 14:01:40 +0000
Message-ID: <45728.rc215636912@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215636912
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +706,57 @@ overrides = super: self: rec {
> [...]
> +    ];
> +    init = ''
> +      /set plugins.var.python.jabber.key "val"
> +    '':
> +  };
> +}</programlisting>
> +    Please keep in mind that <literal>scripts</literal> doesn't require store paths.
> +    WeeChat simply needs to be able to find the specified scripts.

This part is out of date now right?
