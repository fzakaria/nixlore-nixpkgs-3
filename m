From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/krb5: krb5 and services.kerberos_server are at odds with each other
Date: Mon, 07 Dec 2026 23:46:40 +0000
Message-ID: <29623.c7499848874@nixpkgs.nixlore.dev>
In-Reply-To: <29623@nixpkgs.nixlore.dev>
References: <29623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29623#issuecomment-7499848874
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #30014 and #31832 as confirmed in the thread: configuring both the Kerberos client and KDC now gives MIT for both by default.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
