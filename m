From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Work around issues that appear when compiling the 'split' and 'dependent-map' packages with ghcjs
Date: Fri, 02 Jan 2015 23:10:10 +0000
Message-ID: <5534.c68571656@nixpkgs.nixlore.dev>
In-Reply-To: <5534@nixpkgs.nixlore.dev>
References: <5534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5534#issuecomment-68571656
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to add a comment in front of those overrides, explaining why they are there and when they can be removed, so that other people can see what's going on without having to run `git blame`. Also, if you have opened a github issue for the ghcjs team, then it would be great to include the link in the comments (or in the commit message).
