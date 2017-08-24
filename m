From: "nc6" <nc6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Thu, 24 Aug 2017 16:22:53 +0000
Message-ID: <27209.c324685631@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-324685631
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I've just pushed a change to fix the build of `git-annex`, which was (afaict) the only package remaining which fails due to this change (other failures are broken packages). As such, unless you have other comments, I believe this PR is in a good state to be merged!
