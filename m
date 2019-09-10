From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 02:42:19 +0000
Message-ID: <68020.rc322531230@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.2a7ce24ce124@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.2a7ce24ce124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322531230
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-documentation.xml b/nixos/doc/manual/development/writing-documentation.xml
> @@ -10,35 +10,95 @@
> [...]
> 
>    <para>
> -   When this command successfully finishes, it will tell you where the manual
> -   got generated. The HTML will be accessible through the
> -   <filename>result</filename> symlink at
> +   This build will produce a styled and indexed HTML document, and an epub. The
> +   HTML will be accessible through the <filename>result</filename> symlink at
>     <filename>./result/share/doc/nixos/index.html</filename>.

```suggestion
   <filename>./result/share/doc/nixos-manual/html/index.html</filename>.
```
