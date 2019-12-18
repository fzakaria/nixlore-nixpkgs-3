From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 18 Dec 2019 12:33:06 +0000
Message-ID: <75449.c567013060@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-567013060
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another dependency, `hie-bios`, is broken on `haskell-updates`. Something with the test suite. I'll see whether I can fix it easily.

Seems nontrivial to fix. I'll add `dontCheck` for the time being. This should be removed once there is an acceptable answer to https://github.com/mpickering/hie-bios/issues/25#issuecomment-567011935
