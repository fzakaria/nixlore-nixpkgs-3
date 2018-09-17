From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Mon, 17 Sep 2018 06:49:04 +0000
Message-ID: <45960.c421906232@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-421906232
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped it to 5000 (still a fraction of "trunk" or releases), but I also canceled the pointless eval running &ndash; it was between a commit and its revert.  This means we actually should _already have_ all rebuilds ready for the tip of staging-18.09.

EDIT: well, not exactly, as release-18.09 hasn't been merged to staging-18.09 for a long time, so there is lots of rebuilds created just by merging them (I estimated ~8k per platform).
