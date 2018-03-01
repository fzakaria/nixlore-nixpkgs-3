From: "roelvandijk" <roelvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: flag to enable tbb
Date: Thu, 01 Mar 2018 15:10:55 +0000
Message-ID: <36170.c369622192@nixpkgs.nixlore.dev>
In-Reply-To: <36170@nixpkgs.nixlore.dev>
References: <36170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36170#issuecomment-369622192
X-GitHub-Login: roelvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing with `nix-shell -p nox --run "nox-review wip --against 8a10de3749cedc960dee9cdba088193f70f7e771"` I got a build error for `mlt-6.4.1`, but that seems unrelated to my proposed change. It looks like `mlt-6.4.1` doesn't support opencv 3.4.
