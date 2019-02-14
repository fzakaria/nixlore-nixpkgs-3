From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lot of applications marked "linux-only" are also compatible with darwin
Date: Thu, 14 Feb 2019 16:57:31 +0000
Message-ID: <55770.c463704853@nixpkgs.nixlore.dev>
In-Reply-To: <55770@nixpkgs.nixlore.dev>
References: <55770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55770#issuecomment-463704853
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I think you can put these all in one pr. The main thing is to just make sure they both build and run on darwin/macOS.

2. That might be an okay idea as there are lots of cases like this. There are also a lot of cases where things are legitimately Linux-only for non trivial reasons. You can kind of do this already with allowUnsupportedSystem.
