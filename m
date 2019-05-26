From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] treewide: update cargoSha256 hashes for cargo-vendor upgrade
Date: Sun, 26 May 2019 03:44:01 +0000
Message-ID: <62047.c495966023@nixpkgs.nixlore.dev>
In-Reply-To: <62047@nixpkgs.nixlore.dev>
References: <62047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62047#issuecomment-495966023
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think staging is needed though. This is just ~100 rebuilds of packages without any reverse dependencies, which shouldn't be a problem on master. As far as I understand, staging is mostly useful to group together mass updates like stdenv or other packages deep down the dependency tree.
