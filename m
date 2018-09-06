From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 10:01:07 +0000
Message-ID: <45728.rc215567087@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436843@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215567087
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +704,42 @@ overrides = super: self: rec {
> [...]
> +  };
> +}</programlisting>
> +    These values can be overridden manually when running
> +    <literal>weechat --run-command "your-commands"</literal>.
> +  </para>
> +  <para>
> +    The addition of the <literal>init</literal> parameter to the <literal>override</literal> API
> +    of WeeChat allows <literal>Nix</literal> to generate packages that autoconfigure themselves.

So basically just "you can configure WeeChat"? I think the formulation should be improved, at least I'm having a hard time with it.
