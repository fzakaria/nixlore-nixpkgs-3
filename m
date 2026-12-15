From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 19.5.10 -> 19.6.4
Date: Tue, 15 Dec 2026 17:45:34 +0000
Message-ID: <602647.c7744282522@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647#issuecomment-7744282522
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215174534.iTtVP0k1DlHdJ3poSdz8IcaCU95owAzKOhlcnI_lmVo@z>

As a side note, 19.5.11 would resolve all published vulnerabilities too and we aren't affected by any of them. If 19.5.10 (until 19.5.11 / 19.6.4 was released) triggered the vuln checker then that's their problem. And we will almost always have vulnerable packages in Nixpkgs, sometimes including their lockfile, so this shouldn't be our goal.

However I'll review this soon.
