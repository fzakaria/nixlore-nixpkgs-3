From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC: Split docs
Date: Mon, 20 Jun 2016 12:51:42 +0000
Message-ID: <16167.c227133220@nixpkgs.nixlore.dev>
In-Reply-To: <16167@nixpkgs.nixlore.dev>
References: <16167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16167#issuecomment-227133220
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `ghcWithHoogle` is broken after this change. 06489a18507ad43d48bcba9c6147042e2e0d18dd fixes the build, but chances are that this is not all that's required to make `ghcWithHoogle` succeed again.

@rasendubi, how do we mitigate this issue?
