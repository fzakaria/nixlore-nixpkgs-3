From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dontUse$framework$phase to buildRustPackage and friends
Date: Mon, 07 Dec 2026 15:06:51 +0000
Message-ID: <66148.c7486265383@nixpkgs.nixlore.dev>
In-Reply-To: <66148@nixpkgs.nixlore.dev>
References: <66148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66148#issuecomment-7486265383
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo hooks used by `buildRustPackage` can be disabled individually with `dontCargoBuild`, `dontCargoCheck` and `dontCargoInstall` since 042adf08d1c1.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
