From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get error building gitAndTools on macOS
Date: Mon, 07 Dec 2026 11:04:06 +0000
Message-ID: <40783.c7479985144@nixpkgs.nixlore.dev>
In-Reply-To: <40783@nixpkgs.nixlore.dev>
References: <40783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40783#issuecomment-7479985144
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitAndTools` no longer exists (it is a `throw` in `pkgs/top-level/aliases.nix`, packages are at top level now), so this report no longer applies.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
