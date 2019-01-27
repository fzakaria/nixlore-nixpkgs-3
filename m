From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:34:48 +0000
Message-ID: <54659.rc251224055@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251224055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2192,10 +2192,128 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +     </term>
> +     <listitem>
> +       <para>
> +       This setup hook patches installed scripts to use the full path
> +       to the shebang interpreter. A shebang interpreter is the first
> +       commented line of a script telling the operating system
> +       what to use to run this script. In Nix, we want an exact path
> +       to that interpreter to be used. This often replcaes

```suggestion
       to that interpreter to be used. This often replaces
```
