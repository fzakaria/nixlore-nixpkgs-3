From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deepOverride for haskell-ng stalls for a minute then kills the evaluator
Date: Thu, 08 Jan 2015 17:55:02 +0000
Message-ID: <5643.c69219506@nixpkgs.nixlore.dev>
In-Reply-To: <5643@nixpkgs.nixlore.dev>
References: <5643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5643#issuecomment-69219506
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, deepOverride turns out to be crap for anything but non-trivial cases. :-(

See 3c8b33e and 388848f for an alternative solution that works better (for haskell-ng).
