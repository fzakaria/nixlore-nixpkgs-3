From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98dfVersion=E2=80=99_missing_while_evaluat?= =?utf-8?q?ing_dwarf=5Ffortress?=
Date: Thu, 31 Mar 2016 14:17:56 +0000
Message-ID: <13985.c203959158@nixpkgs.nixlore.dev>
In-Reply-To: <13985@nixpkgs.nixlore.dev>
References: <13985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13985#issuecomment-203959158
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now _that's_ interesting.

Can you please install `nix-repl`? Then do this:

```
> nix-repl /foo/nixpkgs
dwarf-fortress
```
