From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sun, 24 Jul 2016 21:11:39 +0000
Message-ID: <15043.c234802640@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-234802640
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I finished triaging @mathnerd's commits. Everything is either already merged, squashed into my commits, or left to be dealt with after (see my `cross-rest` branch). I'm now trying to get travis to pass this---I fixed some legitimate bugs, and the current the current failure is due to somebody else's recent commit.

In light of all this, I am stripping the `semi-wip` prefix.
