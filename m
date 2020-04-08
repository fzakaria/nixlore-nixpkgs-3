From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-syntax-highlighting: add -share script
Date: Wed, 08 Apr 2020 15:54:45 +0000
Message-ID: <84627.rc405631870@nixpkgs.nixlore.dev>
In-Reply-To: <84627.patch.b8a212f625b5@nixpkgs.nixlore.dev>
References: <84627@nixpkgs.nixlore.dev> <84627.patch.b8a212f625b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84627#discussion_r405631870
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/shell-helpers.xml b/doc/builders/packages/shell-helpers.xml
> @@ -16,6 +16,16 @@
>       <literal>fzf</literal>: <command>fzf-share</command>
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     <literal>zsh-autoenv</literal>: <command>zsh-autoenv-share</command>
> +    </para>
> +   </listitem>

Did you intend to include zsh-autoenv in this commit?
