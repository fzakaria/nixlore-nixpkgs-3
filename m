From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qscintilla and dependencies are marked broken on stable
Date: Sun, 10 Nov 2019 13:24:37 +0000
Message-ID: <73148.c552194519@nixpkgs.nixlore.dev>
In-Reply-To: <73148@nixpkgs.nixlore.dev>
References: <73148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73148#issuecomment-552194519
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's pretty odd, I was sure I did fix that.

It has been fixed on master with eb1cd0d27d42f5a3d969a5a87330d1322812b09c, which I was pretty sure I backported to release-19.09. But apparently not…

Let me see if this backport goes smoothly, and prepare a PR for it.

Sorry for thatk
