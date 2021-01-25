From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Mon, 25 Jan 2021 13:02:27 +0000
Message-ID: <20836.c766800155@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-766800155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue that github patch, diff, tarball, etc urls can reference commit hashes of forks (which is probably the major non-human security issue currently. [#20836 (comment)](https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-694966864) contains ideas on how to mitigate this.

Just a quick note that this is not forgotten:

This can be done via the following endpoint which return html:

https://github.com/NixOS/nixpkgs/branch_commits/7bf79f3792894d8f3501ebeea337554b1e861219
https://github.com/NixOS/nixpkgs/branch_commits/8708b6d871ac4213df50f631235aa675f2ccb751
