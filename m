From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazzy: 0.9.5 -> 0.9.6
Date: Wed, 10 Apr 2019 20:34:17 +0000
Message-ID: <59145.c481851289@nixpkgs.nixlore.dev>
In-Reply-To: <59145@nixpkgs.nixlore.dev>
References: <59145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59145#issuecomment-481851289
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR to use `bundlerApp` instead of `bundlerEnv`.

I also accidentally rebased it on top of 8e9796cae (from https://github.com/NixOS/nixpkgs/pull/59252) temporarily, hence the automatic code review request, but undid that as that commit isn't applicable to this PR.
