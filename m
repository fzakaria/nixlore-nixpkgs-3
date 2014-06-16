From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix idris & llvm-general builds
Date: Mon, 16 Jun 2014 20:03:51 +0000
Message-ID: <2941.c46228108@nixpkgs.nixlore.dev>
In-Reply-To: <2941@nixpkgs.nixlore.dev>
References: <2941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2941#issuecomment-46228108
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #2939 fixed the llvm-general commit can probably be skipped.

The other one is still relevant though, I think.
Am 16.06.2014 15:18 schrieb "Peter Simons" notifications@github.com:

> I believe that building the haddock documentation works fine -- what
> doesn't work is building the hyperlinked version of the source code. So
> instead of setting noHaddock = true, it's probably better to set hyperlinkSource
> = false.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2941#issuecomment-46176492.
