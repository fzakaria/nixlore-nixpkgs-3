From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails for projects with no dependencies in Cargo.toml
Date: Mon, 07 Dec 2026 23:21:47 +0000
Message-ID: <22737.c7499325727@nixpkgs.nixlore.dev>
In-Reply-To: <22737@nixpkgs.nixlore.dev>
References: <22737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22737#issuecomment-7499325727
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A crate with no dependencies (empty Cargo.lock deps) builds fine with rustPlatform.buildRustPackage on current master (rustc 1.99.1).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
