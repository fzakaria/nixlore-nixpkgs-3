From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux.overrideAttrs loses passthru
Date: Mon, 07 Dec 2026 22:22:35 +0000
Message-ID: <37249.c7498004077@nixpkgs.nixlore.dev>
In-Reply-To: <37249@nixpkgs.nixlore.dev>
References: <37249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37249#issuecomment-7498004077
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, `linux.overrideAttrs` keeps `passthru`: config, features, kernelOlder and modDirVersion are all present.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
