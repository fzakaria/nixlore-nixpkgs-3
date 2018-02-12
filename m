From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_fwupd:_1.0.1_=E2=86=92_1.0.4?=
Date: Mon, 12 Feb 2018 01:52:03 +0000
Message-ID: <32751.c364812519@nixpkgs.nixlore.dev>
In-Reply-To: <32751@nixpkgs.nixlore.dev>
References: <32751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32751#issuecomment-364812519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh! Searching on upstream's github it appears you've discussed this and we need to update gcab, maybe?

The issue I was reporting was caused by a broken error handler, it has nothing to do with gcab and it was fixed in https://github.com/hughsie/fwupd/commit/5f733f25817356ee1368e2e1407f88b36e8d785a – the “cannot process file of type text/plain” only triggered the bug.

I noticed your issue in [1.0.1](https://github.com/NixOS/nixpkgs/pull/30252#issuecomment-342490756) but since I only needed fwupd as a build dependency for gnome-software, I did not pay it much heed. It should probably be reported upstream.
