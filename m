From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Add ssh backdoor to VM tests infrastructure."
Date: Sat, 19 Jan 2019 19:15:19 +0000
Message-ID: <54330.c455807262@nixpkgs.nixlore.dev>
In-Reply-To: <54330@nixpkgs.nixlore.dev>
References: <54330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54330#issuecomment-455807262
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, the combination of (1) master having things to build (2) builders having misc. issues makes the ofborg tests inconclusive. I can vouch that the `[login installer.simpleUefiSystemdBoot]` tests were fine locally, just as they were with the developer serial console access enabled.
