From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install elasticsearch plugins
Date: Mon, 07 Dec 2026 11:06:15 +0000
Message-ID: <56777.c7480036611@nixpkgs.nixlore.dev>
In-Reply-To: <56777@nixpkgs.nixlore.dev>
References: <56777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56777#issuecomment-7480036611
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure came from plugins built against `elasticsearch` while the service used `elasticsearch-oss`. `elasticsearch-oss` has been removed (3acb3d73ae12), so this mismatch can no longer happen.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
