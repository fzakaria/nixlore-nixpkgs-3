From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not work with private/ssh dependencies
Date: Mon, 07 Dec 2026 23:47:20 +0000
Message-ID: <37010.c7499863783@nixpkgs.nixlore.dev>
In-Reply-To: <37010@nixpkgs.nixlore.dev>
References: <37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37010#issuecomment-7499863783
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documented workaround is `cargoLock.allowBuiltinFetchGit = true` (see the Rust section of the manual), which fetches private git dependencies at evaluation time.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
