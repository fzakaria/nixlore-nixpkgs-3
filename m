From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsparkling - h2o: rWrapper.override 'Couldn't resolve host name'
Date: Mon, 07 Dec 2026 22:19:08 +0000
Message-ID: <41879.c7497923632@nixpkgs.nixlore.dev>
In-Reply-To: <41879@nixpkgs.nixlore.dev>
References: <41879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41879#issuecomment-7497923632
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #136959 ("rPackages.h2o: disable JAR fetching while in nix build").

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
