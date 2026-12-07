From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq service does not check errors in custom configuration (extraConfig)
Date: Mon, 07 Dec 2026 15:46:59 +0000
Message-ID: <41225.c7487503011@nixpkgs.nixlore.dev>
In-Reply-To: <41225@nixpkgs.nixlore.dev>
References: <41225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41225#issuecomment-7487503011
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dnsmasq service now checks its configuration with `dnsmasq --test -C <config>` in preStart (9d50f2dd2fd1, 2025), so a broken extraConfig fails with a clear error.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
