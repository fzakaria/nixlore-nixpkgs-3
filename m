From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Wed, 06 May 2020 01:02:18 +0000
Message-ID: <86496.c624390748@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-624390748
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl That's great it is working for you.

Should we close this issue?  It seems like this workaround is fine for you, but I guess the underlying issue is still there?  Unfortunately, it seems like a decision in GHC upstream to allocate a bunch of virtual memory upon program startup.
