From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: CVE-2019-5435
Date: Sun, 16 Jun 2019 11:52:21 +0000
Message-ID: <63203.r250228443@nixpkgs.nixlore.dev>
In-Reply-To: <63203@nixpkgs.nixlore.dev>
References: <63203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63203#pullrequestreview-250228443
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for looking into this :+1:! 

We are trying to not add that many patches into nixpkgs unless really required. Patches should rather be fetched using a suitable fetcher (`pkgs.fetchpatch`, `pkgs.fetchurl`, …).

Other then that it looks good. I still have to test-build a few packages regardless of the above comment.
