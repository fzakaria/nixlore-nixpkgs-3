From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix gox being a cross compile tool without a cross compilation toolchain
Date: Sun, 21 Sep 2014 10:00:33 +0000
Message-ID: <3600.c56294397@nixpkgs.nixlore.dev>
In-Reply-To: <3600@nixpkgs.nixlore.dev>
References: <3600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3600#issuecomment-56294397
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Difference between the two PRs:

This one only solves the issue for `gox`.
The other one solves the issue for `go` more generally.

I'd prefer to see #3603 get in tbh.
