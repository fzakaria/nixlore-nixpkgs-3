From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip: File format not recognized
Date: Mon, 07 Dec 2026 23:45:20 +0000
Message-ID: <14842.c7499820788@nixpkgs.nixlore.dev>
In-Reply-To: <14842@nixpkgs.nixlore.dev>
References: <14842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14842#issuecomment-7499820788
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strip setup hook now captures strip's stderr and only prints it when the command actually fails (5093766f79b6, 2023-07-19), so the "File format not recognized" noise is gone.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
