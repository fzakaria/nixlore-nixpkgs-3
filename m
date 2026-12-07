From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add shared-mime-info to pcmanfm-qt
Date: Mon, 07 Dec 2026 11:05:59 +0000
Message-ID: <76901.c7480030288@nixpkgs.nixlore.dev>
In-Reply-To: <76901@nixpkgs.nixlore.dev>
References: <76901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76901#issuecomment-7480030288
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system-wide default application for `inode/directory` can be set with `xdg.mime.defaultApplications`; the ordering between several handlers is upstream behaviour (lxqt/lxqt#652).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
