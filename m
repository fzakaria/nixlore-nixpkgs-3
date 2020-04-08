From: "ch1bo" <ch1bo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-syntax-highlighting: add -share script
Date: Wed, 08 Apr 2020 20:13:39 +0000
Message-ID: <84627.rc405786114@nixpkgs.nixlore.dev>
In-Reply-To: <84627.rc405631870@nixpkgs.nixlore.dev>
References: <84627@nixpkgs.nixlore.dev> <84627.rc405631870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84627#discussion_r405786114
X-GitHub-Login: ch1bo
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

Yes, I saw that this was missing as well. It even seemed like fzf was one of the first like this and zsh-autoenv copied from this.
