From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Numpy on PyPy
Date: Thu, 10 Jan 2019 19:45:54 +0000
Message-ID: <53771.c453228655@nixpkgs.nixlore.dev>
In-Reply-To: <53771@nixpkgs.nixlore.dev>
References: <53771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53771#issuecomment-453228655
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, is there a good way to get an armv7 PyPy in nixpkgs? PyPy has a very long compilation (>1 hour and 4GB of RAM), and I believe (though I may be wrong) that cross-compilation changes the hash. In my fork I've added a derivation based off the official binaries, but that seems like a hack. PyPy doesn't support aarch64.
