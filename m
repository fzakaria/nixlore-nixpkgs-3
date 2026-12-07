From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] docker-containers module: add wanted-by option
Date: Mon, 07 Dec 2026 13:49:12 +0000
Message-ID: <86481.c7484071335@nixpkgs.nixlore.dev>
In-Reply-To: <86481@nixpkgs.nixlore.dev>
References: <86481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86481#issuecomment-7484071335
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`virtualisation.oci-containers.containers.<name>.autoStart` now controls `wantedBy` (`nixos/modules/virtualisation/oci-containers.nix`, since 2f7747526cc8); `autoStart = false` gives the requested behaviour.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
