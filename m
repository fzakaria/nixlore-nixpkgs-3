From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octoprint: 1.3.12 -> 1.4.0, use python3
Date: Fri, 27 Mar 2020 16:02:25 +0000
Message-ID: <82392.c605081404@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392#issuecomment-605081404
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`z3` (a dependency of cozy) has a `python` output, which is being overridden by https://github.com/NixOS/nixpkgs/pull/82392/commits/40c012bc855b1e9f96df8cc2186a91332be2d3e6
