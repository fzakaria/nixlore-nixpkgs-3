From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Mon, 27 Feb 2017 00:13:21 +0000
Message-ID: <22764.rc103122325@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc103105527@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc103105527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r103122325
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,63 @@
> [...]
> +
> +<para>Modules that are imported can also be disabled.  The option
> +  declarations and config implementation of a disabled module will be
> +  ignored, allowing another to take it's place.  This can be used to
> +  import a set of modules from another channel while keeping the rest
> +  of the system on a stable release.</para>
> +<para><literal>disabledModules</literal> is a top level attribute like
> +  <literal>options</literal> and <literal>config</literal>.  It

There's not really an overview except for the [writing modules](http://nixos.org/nixos/manual/#sec-writing-modules) section. I could add it there, but I'm not sure if that's the best place.
