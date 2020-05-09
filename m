From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Sat, 09 May 2020 23:11:50 +0000
Message-ID: <87314.rc422558066@nixpkgs.nixlore.dev>
In-Reply-To: <87314.patch.fe48f63c3ce0@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev> <87314.patch.fe48f63c3ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#discussion_r422558066
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -326,6 +326,15 @@ php.override {
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +      When using <literal>buildBazelPackage</literal> from Nixpkgs,
> +      <literal>flat</literal> hash mode is now used for dependencies
> +      instead of <literal>recursive</literal>. This is to better allow
> +      using hashed mirrors where needed. As a result, these hashes
> +      will have changedv.

```suggestion
      will have changed.
```
