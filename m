From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: 2019.3 -> 2019.5
Date: Sat, 26 Oct 2019 12:25:04 +0000
Message-ID: <71476.c546598175@nixpkgs.nixlore.dev>
In-Reply-To: <71476@nixpkgs.nixlore.dev>
References: <71476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71476#issuecomment-546598175
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to leave Darwin on the old version.  The hash of the Linux package is unchaged from the previous commit at `/nix/store/d79x6zfbq3dkvkz19xldamnnias7swd4-mkl-2019.5.281
`, so no need to re-test that one; let me know if the Darwin one still works with the refactored package expressions but the unchanged src version.
