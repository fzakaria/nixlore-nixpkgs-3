From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 05 Sep 2018 21:47:28 +0000
Message-ID: <45728.rc215436156@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215436156
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +704,42 @@ overrides = super: self: rec {
>  }; }
>  </programlisting>
>    </para>
> +  <para>
> +    WeeChat allows to set defaults on startup using the <literal>--run-command</literal>.

Is that implementation detail relevant for the docs?
