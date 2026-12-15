From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-openxc7: init at 1.0.0
Date: Tue, 15 Dec 2026 15:32:30 +0000
Message-ID: <602435.c7740261733@nixpkgs.nixlore.dev>
In-Reply-To: <602435@nixpkgs.nixlore.dev>
References: <602435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602435#issuecomment-7740261733
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> suggestion(blocking): eval is failing on [x86_64-linux](https://github.com/NixOS/nixpkgs/actions/runs/49571428028/job/152638050393), [aarch64-linux](https://github.com/NixOS/nixpkgs/actions/runs/49571428028/job/152638050423), and [aarch64-darwin](https://github.com/NixOS/nixpkgs/actions/runs/49571428028/job/152638050472), the logs name the failing line, see [CI failed or got stuck on my PR](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#ci-failed-or-got-stuck-on-my-pr-what-do-i-do) for what to do next

I was working on it, sorry. should be fixed now. Just bit more complicated to build as I locally can not build the full config for the mentioned ram usage.
