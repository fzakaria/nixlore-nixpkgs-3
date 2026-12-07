From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation incorrect for services.dovecot2.createMailUser
Date: Mon, 07 Dec 2026 15:04:57 +0000
Message-ID: <55059.c7486210277@nixpkgs.nixlore.dev>
In-Reply-To: <55059@nixpkgs.nixlore.dev>
References: <55059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55059#issuecomment-7486210277
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `createMailUser` description was rewritten in ad56a1d988b4 ("nixos/dovecot: add settings option (RFC42)"); it now refers to `services.dovecot2.settings.mail_uid` and `settings.mail_gid`, matching what the module creates.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
