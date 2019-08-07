From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Wed, 07 Aug 2019 21:50:45 +0000
Message-ID: <66161.r272248798@nixpkgs.nixlore.dev>
In-Reply-To: <66161@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#pullrequestreview-272248798
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides a few nits, this looks like a good improvement on stripHash. We don't have tests for this currently, so we need to be a little extra careful with it.
