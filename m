From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Thu, 22 Oct 2026 20:36:38 +0000
Message-ID: <576829.rc4353261135@nixpkgs.nixlore.dev>
In-Reply-To: <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev> <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r4353261135
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022203638.B6jv389PQAdQss8zA5-bo__y32nNzc6p8GlAL_Mo4vY@z>

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -41,7 +41,7 @@ hello.baz.value1
>  
>  ## Common `passthru`-attributes {#sec-common-passthru-attributes}
>  
> -Many `passthru` attributes are situational, so this section only lists recurring patterns.
> +Many `passthru` attributes are situational, so only recurring patterns are listed here.

```suggestion
Many `passthru` attributes are situational; the following are recurring patterns.
```
or
```suggestion
Many `passthru` attributes are situational — the following are recurring patterns.
```
