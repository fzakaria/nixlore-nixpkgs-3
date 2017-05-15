From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Mon, 15 May 2017 06:26:23 +0000
Message-ID: <25758.c301386946@nixpkgs.nixlore.dev>
In-Reply-To: <25758@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#issuecomment-301386946
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate :(. For what it's worth, it looks like it's some underlying dependency change that's killing things. Manually changing the version to 6.20170301.1 (the last version that was actually ever built) still results in test failure. #25755 is making automatic bisect a bit of a pain to track down when this happened.
