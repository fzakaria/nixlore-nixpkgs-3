From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfs regressions on stable kernels
Date: Mon, 09 Feb 2015 10:12:33 +0000
Message-ID: <6231.c73484734@nixpkgs.nixlore.dev>
In-Reply-To: <6231@nixpkgs.nixlore.dev>
References: <6231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6231#issuecomment-73484734
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth mentioning that it seems to affect both xfs and btrfs.

There is also a newly introduced bug in 3.18+ with the xhci stack not being initialized on haswell chips. I don't even know where to go with all of these kernel bugs we keep hitting that no one else seems to have found.
