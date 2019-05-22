From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_?= =?utf-8?q?manual,_add_some_user_notes_=E2=80=A6?=
Date: Wed, 22 May 2019 02:16:35 +0000
Message-ID: <60682.rc286290230@nixpkgs.nixlore.dev>
In-Reply-To: <60682.patch.207edba3d923@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev> <60682.patch.207edba3d923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682#discussion_r286290230
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-user-notes.xml b/doc/package-specific-user-notes.xml
> @@ -0,0 +1,468 @@
> [...]
> +
> +  <section xml:id="sec-steam-nix">
> +   <title>Steam in Nix</title>
> +
> +   <para>
> +    Steam is distributed as a <filename>.deb</filename> file, for now only as
> +    an i686 package (the amd64 package only has documentation). When unpacked,
> +    it has a script called <filename>steam</filename> that in ubuntu (their

```suggestion
    it has a script called <filename>steam</filename> that in Ubuntu (their
```
