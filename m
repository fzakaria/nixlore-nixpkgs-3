From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio needs some cleanup
Date: Mon, 07 Dec 2026 23:47:27 +0000
Message-ID: <38571.c7499866668@nixpkgs.nixlore.dev>
In-Reply-To: <38571@nixpkgs.nixlore.dev>
References: <38571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38571#issuecomment-7499866668
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

platformio-core is now a buildPythonApplication using python3.withPackages, and platformio-chrootenv takes its version from platformio-core, which covers the cleanup listed here.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
