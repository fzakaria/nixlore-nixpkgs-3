From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi issues
Date: Mon, 07 Dec 2026 15:46:37 +0000
Message-ID: <31069.c7487492194@nixpkgs.nixlore.dev>
In-Reply-To: <31069@nixpkgs.nixlore.dev>
References: <31069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31069#issuecomment-7487492194
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jitsi desktop client package was removed in 0a646acd334d (2026-07-24, it relied on gtk2); `jitsi` is now a throwing alias. Note that `jitsi-meet` is a different package.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
