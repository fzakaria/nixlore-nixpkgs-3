From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: handle circular test dependencies
Date: Mon, 07 Dec 2026 15:06:56 +0000
Message-ID: <63168.c7486267779@nixpkgs.nixlore.dev>
In-Reply-To: <63168@nixpkgs.nixlore.dev>
References: <63168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63168#issuecomment-7486267779
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained above by the Python maintainers, cycles cannot exist in the dependency graph; the documented approach is to break the loop by disabling checks on one side (see "How to solve circular dependencies?" in the Python section of the manual).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
