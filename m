From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request (or bug?): make "enable allowUnfree" more clean about where $HOME is
Date: Mon, 07 Dec 2026 23:17:45 +0000
Message-ID: <66702.c7499240457@nixpkgs.nixlore.dev>
In-Reply-To: <66702@nixpkgs.nixlore.dev>
References: <66702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66702#issuecomment-7499240457
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in this thread, Nix cannot know the invoking user's home under sudo, so the message keeps using ~.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
