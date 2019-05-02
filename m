From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_?= =?utf-8?q?manual,_add_some_user_notes_=E2=80=A6?=
Date: Thu, 02 May 2019 19:45:19 +0000
Message-ID: <60682.rc280569169@nixpkgs.nixlore.dev>
In-Reply-To: <60682.patch.bfa2afb1f05f@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev> <60682.patch.bfa2afb1f05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682#discussion_r280569169
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-notes.chapter.md b/doc/package-specific-notes.chapter.md
> @@ -0,0 +1,52 @@
> +---
> +title: Package-specific notes

I feel like this is very similar to https://nixos.org/nixpkgs/manual/#chap-package-notes?

See the intro
```
This chapter contains information about how to use and maintain the Nix expressions for a number of specific packages
such as the Linux kernel or X.org.
```

Any reason why the notes here don't belong there and warrants its own new chapter?
