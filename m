From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_?= =?utf-8?q?manual,_add_some_user_notes_=E2=80=A6?=
Date: Thu, 02 May 2019 05:26:45 +0000
Message-ID: <60682.rc280291755@nixpkgs.nixlore.dev>
In-Reply-To: <60682.rc280263406@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev> <60682.rc280263406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682#discussion_r280291755
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-notes.chapter.md b/doc/package-specific-notes.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +programs. The simplest way to mitigate this problem is exporting the
> +`LOCALE_ARCHIVE` variable pointing to
> +`${glibcLocales}/lib/locale/locale-archive`. The drawback (and the reason this
> +is not the default) is the relatively large (a hundred MiB) size of the full
> +set of locales. It is possible to build a custom set of locales by overriding
> +parameters `allLocales` and `locales` of the package.
> +
> +## Unfree software

Initially I tried to also explain the reasons for the default state (not even visible to search), but decided that I don't want to give the remarks on unfree software too much prominence…
