From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Add PHP section to index
Date: Fri, 01 May 2020 20:26:20 +0000
Message-ID: <86401.rc418722872@nixpkgs.nixlore.dev>
In-Reply-To: <86401.rc418722334@nixpkgs.nixlore.dev>
References: <86401@nixpkgs.nixlore.dev> <86401.rc418722334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86401#discussion_r418722872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -89,14 +87,14 @@ php.buildEnv {
>  }
>  ```
>  
> -##### Example setup for `phpfpm`
> +#### Example setup for `phpfpm` {#ssssec-php-user-guide-installing-with-extensions-phpfpm}

Or maybe just

```suggestion
#### Example setup for `phpfpm` {#ssec-php-user-guide-installing-with-extensions-phpfpm}
```

sub-sub-section is still a sub-section after a fashion.
