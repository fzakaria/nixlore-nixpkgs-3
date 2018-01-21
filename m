From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tablib: 0.10.0 -> 0.12.1
Date: Sun, 21 Jan 2018 20:58:08 +0000
Message-ID: <34115.c359280308@nixpkgs.nixlore.dev>
In-Reply-To: <34115@nixpkgs.nixlore.dev>
References: <34115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34115#issuecomment-359280308
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the "re-enable on Python 3" part from the tile of this PR and from the message of the commit produced by the cherry-picking, as that part of the change doesn't apply to `master`, where `tablib` hadn't been disabled for Python 3.
