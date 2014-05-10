From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide ghcHEAD which is actually closer to HEAD
Date: Sat, 10 May 2014 12:11:27 +0000
Message-ID: <2428.c42740104@nixpkgs.nixlore.dev>
In-Reply-To: <2428@nixpkgs.nixlore.dev>
References: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428#issuecomment-42740104
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the procedure is to bump the version number and sha hash, run a test build, and if that succeeds, then we can update the package in Nixpkgs. I think that's not so great an efffort, right? The biggest effort is figuring out whether a particuar snapshot is useful, i.e. moderately bugfree. Once we know that, bump the data in the build expression is trivial, IMHO.
