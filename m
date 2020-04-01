From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 00:58:45 +0000
Message-ID: <83896.rc401298352@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401298352
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -0,0 +1,72 @@
> [...]
> +and libraries available for each version of PHP.
> +
> +The attribute `php` refers to the latest version of PHP that has undergone
> +sufficient testing in nixpkgs. This may not be the latest and we tend to upgrade
> +to the latest after branch-off for a new NixOS release so we get more testing
> +before the next release.
> +
> +We keep releases as long as they are supported for the entirety of the next

Only versions of PHP that are supported by upstream for the entirety of a given NixOS release will be included in that release of NixOS. See [PHP Supported Versions](https://www.php.net/supported-versions.php).
