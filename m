From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Mon, 14 Dec 2026 13:33:23 +0000
Message-ID: <596822.c7700631379@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#issuecomment-7700631379
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Isabelle update commit currently doesn't update cvc5, and it updates vampire only for this to be immediately reverted next commit. If you could shift these changes from the linter update to the Isabelle bump everything else is good I think. Might be worth moving the Isabelle homeDir addition back too, but that's less of a need
