From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: add patch for CVE-2018-14647
Date: Sun, 17 Feb 2019 08:18:30 +0000
Message-ID: <52996.c464428053@nixpkgs.nixlore.dev>
In-Reply-To: <52996@nixpkgs.nixlore.dev>
References: <52996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52996#issuecomment-464428053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this unresolved is probably a bad PR, though we do have the newest expat on both master and 18.09 (and build python `--with-system-expat`), so we probably [aren't affected](https://bugs.python.org/issue34623#msg324954).
> It's not a security issue with recent versions of libexpat. The library initializes the salt from a good entry source by default.
