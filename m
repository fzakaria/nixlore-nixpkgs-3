From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/reviewing-contributions: nix-review instead of nox-review
Date: Fri, 08 Mar 2019 14:30:12 +0000
Message-ID: <57076.rc263795340@nixpkgs.nixlore.dev>
In-Reply-To: <57076.patch.22d083e65982@nixpkgs.nixlore.dev>
References: <57076@nixpkgs.nixlore.dev> <57076.patch.22d083e65982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57076#discussion_r263795340
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/reviewing-contributions.xml b/doc/reviewing-contributions.xml
> @@ -187,14 +187,14 @@ $ git rebase --onto nixos-unstable BASEBRANCH FETCH_HEAD <co
> [...]
> -       The <link xlink:href="https://github.com/madjar/nox">nox</link> tool can
> -       be used to review a pull request content in a single command. It doesn't
> -       rebase on a channel branch so it might trigger multiple source builds.
> +       The <link xlink:href="https://github.com/Mic92/nix-review">nix-review</link>
> +       tool can be used to review a pull request content in a single command.
>         <varname>PRNUMBER</varname> should be replaced by the number at the end
> -       of the pull request title.
> +       of the pull request title. You can also provide the full github pull

```suggestion
       of the pull request title. You can also provide the full GitHub pull
```
