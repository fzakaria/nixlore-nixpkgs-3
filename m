From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchutils: fix and 0.3.3 -> 0.3.4
Date: Mon, 09 Apr 2018 11:22:03 +0000
Message-ID: <38618.c379719024@nixpkgs.nixlore.dev>
In-Reply-To: <38618@nixpkgs.nixlore.dev>
References: <38618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38618#issuecomment-379719024
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this has been attempted before but reverted because it breaks stuff: https://github.com/plesiv/nixpkgs/commit/814772e93e1dd38d0a097521296350e7e0be4926#diff-72c9cc0fb6f081e0d88ee8dcd9306fcb

So I think in order to update this, we need to make a `patchutils_0_3_3` referring to the old version and have fetchpatch use it.
