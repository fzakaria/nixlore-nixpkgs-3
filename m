From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount nfs shares as user in dolphin using KDE
Date: Mon, 07 Dec 2026 22:21:38 +0000
Message-ID: <24913.c7497982087@nixpkgs.nixlore.dev>
In-Reply-To: <24913@nixpkgs.nixlore.dev>
References: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-7497982087
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround in this [comment](https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-785321963) is a setuid `security.wrappers."mount.nfs"` wrapper, with `owner` and `group` set explicitly since 21.11 ([comment](https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-983258129)). Two users confirmed it works.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
