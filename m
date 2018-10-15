From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport 18.09: haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 22:00:52 +0000
Message-ID: <48486.c430029657@nixpkgs.nixlore.dev>
In-Reply-To: <48486@nixpkgs.nixlore.dev>
References: <48486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48486#issuecomment-430029657
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that re-enabling tests on `cryptonite` on 18.09 is a fine idea, but note that the other effect of this patch -- to fix `cryptonite` on `aarch64` -- will not have any effect on 18.09 until 4babe7f799e826a040869728a0be56c68071c0ea and a1600d0aa8f9eee9f6d6cd067d6cbdb1fdd51d46, which made GHC work on `aarch64`, are also backported.
