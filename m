From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add example usage for breakpointHook
Date: Mon, 26 Nov 2018 10:47:48 +0000
Message-ID: <51005.rc236203181@nixpkgs.nixlore.dev>
In-Reply-To: <51005.rc236175850@nixpkgs.nixlore.dev>
References: <51005@nixpkgs.nixlore.dev> <51005.rc236175850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51005#discussion_r236203181
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2455,7 +2455,17 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +       use it first add <literal>cntr</literal> to your
> +       <literal>environment.systemPackages</literal> on NixOS or alternatively to
> +       the root user on non-NixOS systems. Then in the package that is supposed
> +       to be inspected, add <literal>breakpointHook</literal> to
> +       <literal>nativeBuildInputs</literal>.
> +<programlisting>
> +         nativeBuildInputs = [ breakpointHook ];
> +       </programlisting>

This was formatted with `make format`.
