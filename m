From: "lhecker" <lhecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: 2.0.0 -> 2.1.0
Date: Fri, 25 Dec 2026 00:55:46 +0000
Message-ID: <606944.c8051457560@nixpkgs.nixlore.dev>
In-Reply-To: <606944@nixpkgs.nixlore.dev>
References: <606944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606944#issuecomment-8051457560
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Set checkType = "debug" because the arena doctest requires debug-only borrow checks. This matches upstream's test profile while preserving the release build. No tests were disabled.

Ah woops, sorry about that.
