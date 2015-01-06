From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghc-with-packages: add an optional exposeGhc parameter (was: Second patchset resulting from the Darwin work)
Date: Tue, 06 Jan 2015 14:56:42 +0000
Message-ID: <5605.c68874980@nixpkgs.nixlore.dev>
In-Reply-To: <5605@nixpkgs.nixlore.dev>
References: <5605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5605#issuecomment-68874980
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the assert in ccache might cause issues evaluating tarball. Recently master broke for Travis and the fix was to assert away freebsd in the rust compiler.
