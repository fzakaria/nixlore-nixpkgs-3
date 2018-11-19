From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 14:28:40 +0000
Message-ID: <50674.rc234637912@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234637912
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -147,12 +149,13 @@
> [...]
> +       would be <literal>x86_64-unknown-linux-gnu</literal> and
> +       <literal>aarch64-apple-darwin14</literal>. This is a standard format
> +       called the "LLVM target triple", as they are pioneered by LLVM. In the
> +       4-part form, this corresponds to
> +       <literal>[cpu]-[vendor]-[os]-[abi]</literal>. This format is strictly
> +       more informative than the "Nix host double", as the previous format could
>         analogously be termed. This needs a better name than
>         <varname>config</varname>!

Do we have an issue for this?
