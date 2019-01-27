From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:38:27 +0000
Message-ID: <54659.rc251224134@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251224134
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2192,10 +2192,128 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +      <literal>audit-tmpdir.sh</literal>
> +     </term>
> +     <listitem>
> +       <para>
> +       This verifies that no references are left from the install
> +       binaries to the directory used to build those binaries. This
> +       ensures that the binaries do not need things outside the Nix
> +       store. This currently Linux only.

```suggestion
       store. This is currently supported in Linux only.
```
