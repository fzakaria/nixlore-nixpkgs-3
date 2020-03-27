From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/security/b3sum: fix cargo hash
Date: Fri, 27 Mar 2020 01:04:02 +0000
Message-ID: <82515.c604762235@nixpkgs.nixlore.dev>
In-Reply-To: <82515@nixpkgs.nixlore.dev>
References: <82515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82515#issuecomment-604762235
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice if someone could get the old FOD off a binary cache somewhere and `diff` it to see what actually happened, but in the meantime it's correct on master and this backport fixes the bad build on 20.03 for ZHF, so worth merging.
