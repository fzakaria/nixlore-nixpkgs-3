From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geth: add top-level package
Date: Wed, 25 May 2016 17:44:42 +0000
Message-ID: <15702.c221651921@nixpkgs.nixlore.dev>
In-Reply-To: <15702@nixpkgs.nixlore.dev>
References: <15702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15702#issuecomment-221651921
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I named this package `geth` because that's the name of the main executable it provides, and so that's commonly what the program is referred to.

Other possibilities would be:
- `go-ethereum`, which is the name of the git repo
- `ethereum.go` or `ethereum.geth`, if we wanted to create an ethereum group, because there are other related ethereum projects that could be added in the future
