From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/partition.nix: remove
Date: Wed, 06 May 2020 19:34:31 +0000
Message-ID: <87084.c624846960@nixpkgs.nixlore.dev>
In-Reply-To: <87084@nixpkgs.nixlore.dev>
References: <87084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87084#issuecomment-624846960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, this was a replacement for the broken testsuite in the nixpart/blivet in nixpkgs a long time ago. However, as this package itself is broken too, I don't really see a reason to keep it. We can always revive it from the git history if we want.
