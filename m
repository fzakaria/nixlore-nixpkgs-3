From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: document ways of obtaining source hashes
Date: Fri, 11 Jan 2019 11:31:26 +0000
Message-ID: <53785.rc247085108@nixpkgs.nixlore.dev>
In-Reply-To: <53785.patch.2898377cd9f8@nixpkgs.nixlore.dev>
References: <53785@nixpkgs.nixlore.dev> <53785.patch.2898377cd9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53785#discussion_r247085108
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -876,6 +876,107 @@ src = fetchFromGitHub {
> [...]
> +     provides <literal>md5</literal>, don't use it, compute
> +     <literal>sha256</literal> instead).
> +    </para>
> +    <para>
> +     A little nuance is that <literal>nix-prefetch-*</literal> tools produce
> +     hash encoded with <literal>base32</literal>, but upstream usually provides
> +     hexadecimal (<literal>base16</literal>) encoding. Fetchers understand both
> +     formats. Nixpkgs doesn't stadartize on any one format.

```suggestion
     formats. Nixpkgs does not standardize on any one format.
```
