From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken .desktop file for racket
Date: Mon, 07 Dec 2026 11:06:10 +0000
Message-ID: <82953.c7480034567@nixpkgs.nixlore.dev>
In-Reply-To: <82953@nixpkgs.nixlore.dev>
References: <82953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82953#issuecomment-7480034567
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The racket package now installs `drracket.desktop` with an absolute `Exec=` path into the store (checked on racket 9.3).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
