From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation indexes
Date: Wed, 19 Aug 2015 12:02:37 +0000
Message-ID: <9326.c132562526@nixpkgs.nixlore.dev>
In-Reply-To: <9326@nixpkgs.nixlore.dev>
References: <9326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9326#issuecomment-132562526
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Ah, right, so, strictly speaking, it doesn't close what you wanted
in #8519. But IMO the correct way to proceed about user profiles is to
patch buildEnv in nix-env in a way similar to this, see my last comment
in https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-131877428.
