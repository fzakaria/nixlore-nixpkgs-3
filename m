From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalbeat service fails to start
Date: Mon, 07 Dec 2026 11:05:42 +0000
Message-ID: <70949.c7480023710@nixpkgs.nixlore.dev>
In-Reply-To: <70949@nixpkgs.nixlore.dev>
References: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949#issuecomment-7480023710
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The journalbeat package was removed (`*beat6: remove`, 426fbcb5a6f1), so this 6.x startup failure no longer applies.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
