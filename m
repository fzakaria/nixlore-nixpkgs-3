From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 10:55:18 +0000
Message-ID: <45728.rc215582586@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436656@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215582586
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +704,42 @@ overrides = super: self: rec {
> [...]
> +      /even
> +      /more
> +      /commands
> +    '';
> +  };
> +}</programlisting>
> +    These values can be overridden manually when running
> +    <literal>weechat --run-command "your-commands"</literal>.

Oh I just saw that you already implemented that.
