From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: support older Python versions
Date: Tue, 29 Dec 2026 04:26:38 +0000
Message-ID: <608698.r6540037128@nixpkgs.nixlore.dev>
In-Reply-To: <608698@nixpkgs.nixlore.dev>
References: <608698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608698#pullrequestreview-6540037128
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229042638.Ce5OxKET-FtTX3FifTs4Bp3FdBjz36jhslp9XXWxBFo@z>

Approved.

I tested this change, and this *does* resolve #607240. I also tested that `python311Packages.sphinx` and `python312Packages.sphinx` both build without errors. My comment about possibly dropping Python 3.10 / sphinx 8 still stands, but otherwise, this looks good to me.

Reviewed-by: LRFLEW <LRFLEW@users.noreply.github.com>
