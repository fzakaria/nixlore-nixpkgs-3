From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_IDLE_(Python=E2=80=99s_Integrated_Development_and_Learning_?= =?utf-8?q?Environment)_fails_do_run?=
Date: Wed, 12 Feb 2020 22:12:47 +0000
Message-ID: <79484.c585444149@nixpkgs.nixlore.dev>
In-Reply-To: <79484@nixpkgs.nixlore.dev>
References: <79484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79484#issuecomment-585444149
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p python3Packages.python python3Packages.tkinter --command idle
```
works.

Maybe a note in the manual would help.
