From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 25 Nov 2026 19:26:26 +0000
Message-ID: <582923.c7172299532@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#issuecomment-7172299532
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125192626.t3MqizFqlzTb-jOFR9TN7O2wsKw77_LrIFbSUKCMZy8@z>

Rebased on current master and retargeted to master: #583840 merged and carries aiosqlite 0.22.1, so the aiosqlite commit is gone. Bumped to hassette 0.64.0 and the integration to 0.8.0 (0.65+ needs cyclopts 5.5, which nixpkgs does not have yet).
