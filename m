From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 10 Feb 2020 04:56:59 +0000
Message-ID: <78501.c583955470@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-583955470
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto staging and cherry-picked in the broot update so I could re-compute the sha, but made no other material changes.  I think this will (probably?) still cause git merge conflicts on broot, but as stacked my final commit has the "right" value.
