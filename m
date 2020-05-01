From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Add PHP section to index
Date: Fri, 01 May 2020 18:36:42 +0000
Message-ID: <86401.rc418677486@nixpkgs.nixlore.dev>
In-Reply-To: <86401.patch.e31a68ddba14@nixpkgs.nixlore.dev>
References: <86401@nixpkgs.nixlore.dev> <86401.patch.e31a68ddba14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86401#discussion_r418677486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -1,10 +1,8 @@
>  # PHP

There is a pandoc extension, not sure if enabled by default, that allows defining ids. All headings need to have IDs specified to maintain permanent reference.

```suggestion
# PHP {#sec-language-php}
```
