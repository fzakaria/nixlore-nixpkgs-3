From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Fri, 14 Feb 2020 14:31:59 +0000
Message-ID: <69310.c586312879@nixpkgs.nixlore.dev>
In-Reply-To: <69310@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#issuecomment-586312879
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh As far as I am concerned, waf is a library that allows you to create your own build system. Yes, you have to use their executable as an entry point and don't do explicit imports in most of the cases, but it still acts as a library.

Either that or removing the python fallback which feels hackish.
Either way we need to choose before 20.03. it's a simple problem.
