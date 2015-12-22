From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Tue, 22 Dec 2015 12:58:30 +0000
Message-ID: <11750.c166610911@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-166610911
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I just pushed a fix for some typos; that should fix many of the failures. There are a few failures due to upstream problems; those will need to be tracked down by hand. The rest are from outdated dependencies; for that, we need to remove our hand-written Emacs packages. We've been discussing this at #11503.
