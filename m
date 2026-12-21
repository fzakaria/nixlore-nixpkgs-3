From: "RamReso" <RamReso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] candle: 1.1.8 -> 11.11
Date: Mon, 21 Dec 2026 13:04:45 +0000
Message-ID: <474093.c7912926140@nixpkgs.nixlore.dev>
In-Reply-To: <474093@nixpkgs.nixlore.dev>
References: <474093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474093#issuecomment-7912926140
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matti-kariluoma could you please review this PR?

@iedame this update removes the custom installPhase, including your Darwin fix, so the Darwin build may be broken. Would you be able to test it and possibly contribute a fix?
