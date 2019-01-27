From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 11:53:08 +0000
Message-ID: <54659.rc251232704@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251232704
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2302,6 +2420,15 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +    </variablelist>
> +  </para>
> +
> +  <para>
> +   Here are some more packages that provide a setup hook. Since the
> +   mechanism is modular, this probably isn't an exhaustive list. Then
> +   again, since the mechanism is only to be used as a last resort, it
> +   might be.

```suggestion
   might cover most uses.
```
