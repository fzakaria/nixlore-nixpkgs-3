From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 61.0.3163.100 -> 62.0.3202.62
Date: Sat, 21 Oct 2017 14:00:00 +0000
Message-ID: <30603.c338399763@nixpkgs.nixlore.dev>
In-Reply-To: <30603@nixpkgs.nixlore.dev>
References: <30603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30603#issuecomment-338399763
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've committed your current patch, because it contains security updates: https://github.com/NixOS/nixpkgs/commit/f0a0f02b226be1f81bb6181d073ce3c2e59d8ee3

Leaving the PR open, for further investigations into the `63` build.
The failure, you're getting looks like a missing `gn-bootstrap` patch.
