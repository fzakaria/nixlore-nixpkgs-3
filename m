From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: bleach 1.4.3 -> 1.5
Date: Wed, 28 Dec 2016 06:58:42 +0000
Message-ID: <21450.r14530378@nixpkgs.nixlore.dev>
In-Reply-To: <21450@nixpkgs.nixlore.dev>
References: <21450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21450#pullrequestreview-14530378
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Python devs often pin dependency versions in `setup.py` or worse `requirements.txt` which we then need to unpin. I guess that's what's going on here.
