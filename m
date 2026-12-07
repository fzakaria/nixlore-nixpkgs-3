From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix utilities not passing command line arguments to derivations that use lib.setFunctionArgs
Date: Mon, 07 Dec 2026 11:06:41 +0000
Message-ID: <73765.c7480046965@nixpkgs.nixlore.dev>
In-Reply-To: <73765@nixpkgs.nixlore.dev>
References: <73765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73765#issuecomment-7480046965
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained above, `lib.setFunctionArgs` is a nixpkgs abstraction the Nix CLI does not read; this would be a feature request for NixOS/nix rather than nixpkgs.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
