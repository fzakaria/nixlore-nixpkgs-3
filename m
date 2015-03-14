From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Sat, 14 Mar 2015 18:03:06 +0000
Message-ID: <5529.c80645917@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-80645917
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consistent naming in nixpkgs would be nice. Probably a topic for the mailing list.

Sorry for the slow review process. I agree with @vbgl that it would be easier to review in smaller pieces. It doesn't have to be 100 different PRs... e.g. it's probably fine to stick all the new OCaml modules in one PR, if they're all similar to each other. To be honest I haven't yet taken the time to learn how many different kinds of thing this PR does (partly due to laziness) which would be the first step for me to really review this. I think a PR that just does one kind of thing (add new OCaml modules, even if it's 30 of them at once) would be easier to review.

Fixing little things after merging is probably fine, but I haven't found the time to read the PR yet except for little pieces :-(
