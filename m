From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add example usage for breakpointHook
Date: Sun, 25 Nov 2018 07:59:04 +0000
Message-ID: <51005.rc236063786@nixpkgs.nixlore.dev>
In-Reply-To: <51005.patch.eae491cabb17@nixpkgs.nixlore.dev>
References: <51005@nixpkgs.nixlore.dev> <51005.patch.eae491cabb17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51005#discussion_r236063786
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2455,7 +2455,17 @@ addEnvHooks "$hostOffset" myBashFunction
>         use the cntr exec subcommand. Note that <command>cntr</command> also
>         needs to be executed on the machine that is doing the build, which might
>         be not the case when remote builders are enabled.
> -       <command>cntr</command> is only supported on linux based platforms.
> +       <command>cntr</command> is only supported on linux based platforms. To
> +       use it first add <literal>cntr</literal> to your
> +       <literal>environment.systemPackaes</literal> on NixOS or alternativly to
> +       the root user on non-nixos systems. Then in the package that is supposed

```suggestion
       the root user on non-NixOS systems. Then in the package that is supposed
```
