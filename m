From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gephi: SIGSEGV error while loading GUI
Date: Wed, 15 Nov 2023 19:46:27 +0000
Message-ID: <66214.c1813161670@nixpkgs.nixlore.dev>
In-Reply-To: <66214@nixpkgs.nixlore.dev>
References: <66214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66214#issuecomment-1813161670
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar crash at startup, but for the symbol `_XLockDisplay`. I'm running on Ubuntu 18.04 with the latest from nixpkgs-unstable.
