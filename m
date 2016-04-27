From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.7.5 -> 1.9.0
Date: Wed, 27 Apr 2016 14:08:21 +0000
Message-ID: <14973.c215095324@nixpkgs.nixlore.dev>
In-Reply-To: <14973@nixpkgs.nixlore.dev>
References: <14973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14973#issuecomment-215095324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan try running `nox-review` with the `-k` flag and check what else is failing. If this is the only one, or one of the few, then likely this could be merged. Even so, cc the maintainer of `node-gyp`.
Maybe its @cillianderoiste or @Havvy ?
