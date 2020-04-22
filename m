From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Wed, 22 Apr 2020 22:01:21 +0000
Message-ID: <84673.c618063473@nixpkgs.nixlore.dev>
In-Reply-To: <84673@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#issuecomment-618063473
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to merge this just to not upset me, I'm not too invested, just wanted to see if it's possible to fix some of the broken packages using a simple script:)

Anyway, #85805 built for me - had to drop `bibletime` and `write_stylus` since they'd require backporting more commits which is probably out of scope. Also `luckybackup` was added after 19.09 was forked and according to git log it probably never worked??
