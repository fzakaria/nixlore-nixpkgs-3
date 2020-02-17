From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Mon, 17 Feb 2020 02:35:16 +0000
Message-ID: <80191.c586793255@nixpkgs.nixlore.dev>
In-Reply-To: <80191@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#issuecomment-586793255
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some background on the code in question: 7131e06214560625cc85b89d93df3764d223a6e6 #22810

We might be able to remove this logic altogether if the there is no size limit on the recent macOS versions. If that's not the case, this PR is doing the right fix, as far as I understand now.
