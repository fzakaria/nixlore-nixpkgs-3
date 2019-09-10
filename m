From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 00:44:10 +0000
Message-ID: <68020.rc322511009@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.76dcc0b992d2@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.76dcc0b992d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322511009
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
> @@ -189,7 +187,7 @@
>      desired outputs or it moves the files during the fixup phase. Each group of
>      file types has an <varname>outputFoo</varname> variable specifying the
>      output name where they should go. If that variable isn't defined by the
> -    derivation writer, it is guessed &ndash; a default output name is defined,
> +    derivation writer, it is guessed &#x2013; a default output name is defined,

I like to use it too. That’s why I have `Compose` key enabled:
```suggestion
    derivation writer, it is guessed – a default output name is defined,
```
