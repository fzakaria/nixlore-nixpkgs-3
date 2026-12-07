From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vpnc does not work with systemd-resolved
Date: Mon, 07 Dec 2026 11:06:19 +0000
Message-ID: <54620.c7480038477@nixpkgs.nixlore.dev>
In-Reply-To: <54620@nixpkgs.nixlore.dev>
References: <54620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54620#issuecomment-7480038477
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vpnc-script` now detects systemd-resolved and configures DNS through `resolvectl` instead of resolvconf.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
