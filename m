From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use ql2nix in nixpkgs
Date: Mon, 07 Dec 2026 13:48:48 +0000
Message-ID: <60003.c7484060805@nixpkgs.nixlore.dev>
In-Reply-To: <60003@nixpkgs.nixlore.dev>
References: <60003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60003#issuecomment-7484060805
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old `lispPackages` set was removed in 0467444d968a (2023) and replaced by the new lisp-modules infrastructure (`sbclPackages` etc.), which is generated from a Quicklisp import (`pkgs/development/lisp-modules/ql-import.lisp`).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
