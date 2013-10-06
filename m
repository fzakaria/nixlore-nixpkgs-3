From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add asciidocFull (and dblatexFull dependency)
Date: Sun, 06 Oct 2013 10:01:51 +0000
Message-ID: <1043.c25765439@nixpkgs.nixlore.dev>
In-Reply-To: <1043@nixpkgs.nixlore.dev>
References: <1043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1043#issuecomment-25765439
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other expressions, we have added some suffix like "-full" to the name of the derivation (i.e. via `appendToName`). This also makes nix-env prefer those variants automatically.
