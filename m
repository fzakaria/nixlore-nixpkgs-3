From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 05 Sep 2018 14:46:31 +0000
Message-ID: <45784.c418758357@nixpkgs.nixlore.dev>
In-Reply-To: <45784@nixpkgs.nixlore.dev>
References: <45784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45784#issuecomment-418758357
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If fish works, then LGTM.

Can somebody merge this? Please also backport to 18.09.

This fixes #18946, #33219, #46091 and unblocks #44497.
