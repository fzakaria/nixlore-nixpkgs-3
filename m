From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious "bash: hash: hashing disabled" when activating virtualenv
Date: Mon, 07 Dec 2026 22:14:22 +0000
Message-ID: <69396.c7497807981@nixpkgs.nixlore.dev>
In-Reply-To: <69396@nixpkgs.nixlore.dev>
References: <69396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69396#issuecomment-7497807981
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, with `set +h`, sourcing a venv `activate` and running `deactivate` both return 0 with no "hashing disabled" warning (checked with Python 3.14).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
