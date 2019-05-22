From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_?= =?utf-8?q?manual,_add_some_user_notes_=E2=80=A6?=
Date: Wed, 22 May 2019 02:15:32 +0000
Message-ID: <60682.rc286290070@nixpkgs.nixlore.dev>
In-Reply-To: <60682.patch.207edba3d923@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev> <60682.patch.207edba3d923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682#discussion_r286290070
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-user-notes.xml b/doc/package-specific-user-notes.xml
> @@ -0,0 +1,468 @@
> [...]
> +
> + <section xml:id="unfree-software">
> +  <title>Unfree software</title>
> +
> +  <para>
> +   All users of Nixpkgs are free software users, and many users (and
> +   developers) of Nixpkgs want to limit and tightly control their exposure to
> +   unfree software. At the same many users need (or want) to run some specific

```suggestion
   unfree software. At the same time, many users need (or want) to run some specific
```
