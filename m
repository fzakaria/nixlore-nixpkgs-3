From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: default unpack can unpack bzip2 as well
Date: Sun, 02 Feb 2020 22:45:39 +0000
Message-ID: <79127.c581186104@nixpkgs.nixlore.dev>
In-Reply-To: <79127@nixpkgs.nixlore.dev>
References: <79127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79127#issuecomment-581186104
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per tip from @samueldr on IRC, all bz2 tarballs should be named `*.tar.bz2`, which will be caught by the `*.tar.*` clause in the conditional already; hence we don't need the explicit clause for bz2.
