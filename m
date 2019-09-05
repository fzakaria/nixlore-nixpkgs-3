From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: 0.56 -> 0.57
Date: Thu, 05 Sep 2019 01:45:03 +0000
Message-ID: <68060.c528159837@nixpkgs.nixlore.dev>
In-Reply-To: <68060@nixpkgs.nixlore.dev>
References: <68060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68060#issuecomment-528159837
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! Sorry for missing that! Thanks for testing-- I actually only tested this w/musl, which apparently doesn't trigger this.  No warn_unused_result attributes in musl's headers, looks like.

Will fix in a few, thanks!
