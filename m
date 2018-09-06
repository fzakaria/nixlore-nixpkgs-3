From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 06:25:40 +0000
Message-ID: <45728.rc215507956@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436156@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215507956
X-GitHub-Login: Ma27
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

it might be a matter of taste, but I prefer docs that well me what happens under the hood :)
