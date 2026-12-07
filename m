From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra service fails to correctly set PostgreSQL configuration when services.postgresql.authentication is already set
Date: Mon, 07 Dec 2026 15:48:09 +0000
Message-ID: <32063.c7487536605@nixpkgs.nixlore.dev>
In-Reply-To: <32063@nixpkgs.nixlore.dev>
References: <32063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32063#issuecomment-7487536605
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked on current master: with services.hydra enabled and services.postgresql.authentication set elsewhere, both entries are merged (the option is types.lines).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
