From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc : improved and cleanup of submitting-changes
Date: Wed, 02 Oct 2019 12:26:03 +0000
Message-ID: <70208.rc330518829@nixpkgs.nixlore.dev>
In-Reply-To: <70208.r296199072@nixpkgs.nixlore.dev>
References: <70208@nixpkgs.nixlore.dev> <70208.r296199072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70208#discussion_r330518829
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -178,7 +171,7 @@ Additional information.
>     </listitem>
>     <listitem>
>      <para>
> -     Rebase you branch against current <command>master</command>.
> +     <link xlink:href="https://git-scm.com/book/en/v2/Git-Branching-Rebasing">Rebase</link> you branch against current <command>master</command>.

```suggestion
     <link xlink:href="https://git-scm.com/book/en/v2/Git-Branching-Rebasing">Rebase</link> your branch against current <command>master</command>.
```
