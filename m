From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190123 -> 0.0.20190406 [backport 19.03]
Date: Thu, 09 May 2019 12:36:46 +0000
Message-ID: <59762.c490885128@nixpkgs.nixlore.dev>
In-Reply-To: <59762@nixpkgs.nixlore.dev>
References: <59762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59762#issuecomment-490885128
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, the 0.0.20190406 breakage was fixed on master in 2c3ab523d3fc47c2bbb1a34e09096e02be884fde, but not backported yet.

Rebased this PR and cherry-picked on top, builds fine for me.
