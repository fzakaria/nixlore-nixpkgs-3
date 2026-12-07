From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: sha256 depends on name
Date: Mon, 07 Dec 2026 22:17:47 +0000
Message-ID: <85703.c7497891477@nixpkgs.nixlore.dev>
In-Reply-To: <85703@nixpkgs.nixlore.dev>
References: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703#issuecomment-7497891477
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchCargoTarball` was removed in PR #394012 ("rustPlatform.fetchCargoTarball: drop"); Rust packages now use `cargoHash` with the vendored fetcher.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
