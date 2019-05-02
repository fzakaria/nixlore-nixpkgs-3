From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_?= =?utf-8?q?manual,_add_some_user_notes_=E2=80=A6?=
Date: Thu, 02 May 2019 20:34:24 +0000
Message-ID: <60682.rc280585657@nixpkgs.nixlore.dev>
In-Reply-To: <60682.rc280569169@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev> <60682.rc280569169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682#discussion_r280585657
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-notes.chapter.md b/doc/package-specific-notes.chapter.md
> @@ -0,0 +1,52 @@
> +---
> +title: Package-specific notes

> Actually, maybe it should be split with package use notes going closer to the beginning and package editing notes staying after all the explanations of package writing?

Subsections like that could help, yes.

```
# Packages Notes:

## Using packages
[explanation/intro]

## Writing packages
[explanation/intro]
```
If I'm understanding correctly?
