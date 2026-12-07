From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin.passthru.updateScript fails with sandboxing disabled
Date: Mon, 07 Dec 2026 23:22:10 +0000
Message-ID: <28878.c7499334065@nixpkgs.nixlore.dev>
In-Reply-To: <28878@nixpkgs.nixlore.dev>
References: <28878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28878#issuecomment-7499334065
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script now uses its own temporary GNUPGHOME (aee879c98f68), and running firefox-bin-unwrapped.passthru.updateScript on current master completes with a good gpgv signature on the Mozilla SHA256SUMS.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
