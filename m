From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Mon, 07 Dec 2026 15:48:03 +0000
Message-ID: <59124.c7487533840@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-7487533840
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked on current master: the influxdb service closure contains no JDK on x86_64-linux, collectd-data contains none on aarch64-linux, and the configuration evaluates without allowing unfree packages.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
