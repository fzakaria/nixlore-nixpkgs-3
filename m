From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status-rust: Potentially missing optional dependencies
Date: Mon, 07 Dec 2026 11:06:04 +0000
Message-ID: <79140.c7480032441@nixpkgs.nixlore.dev>
In-Reply-To: <79140@nixpkgs.nixlore.dev>
References: <79140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79140#issuecomment-7480032441
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream i3status-rust reads `/sys` directly (`src/blocks/battery/sysfs.rs`) and does not need sysfsutils; fonts are regular user/system font configuration.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
