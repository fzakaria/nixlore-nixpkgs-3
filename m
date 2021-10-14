From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Thu, 14 Oct 2021 02:48:55 +0000
Message-ID: <72074.c942896227@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-942896227
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think a way to help could be:
fork nixpkgs and checkout the structured-attrs branch
run `git rebase -i origin/master` and solve the merge conflicts (300 or so)
this should also clean up the commit list and order it
