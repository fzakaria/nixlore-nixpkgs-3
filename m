From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 26 Apr 2020 14:10:09 +0000
Message-ID: <85026.rc415319343@nixpkgs.nixlore.dev>
In-Reply-To: <85026.rc414907596@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev> <85026.rc414907596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#discussion_r415319343
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -135,69 +135,69 @@
> [...]
>         All upstream PHP extensions are available under <package><![CDATA[php.extensions.<name?>]]></package>.
>       </para>
>       <para>
> -       The updated <literal>php</literal> attribute is now easily customizable to your liking
> -       by using extensions instead of writing config files or changing configure flags.
> -
> -       Therefore we have removed the following configure flags:
> +       All PHP <literal>config</literal> flags have been deprecated

Yeah, `removed` makes more sense. I'll change it. :)
