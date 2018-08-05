From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: use python3
Date: Sun, 05 Aug 2018 23:12:02 +0000
Message-ID: <44398.c410555342@nixpkgs.nixlore.dev>
In-Reply-To: <44398@nixpkgs.nixlore.dev>
References: <44398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44398#issuecomment-410555342
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I think just a big number of rebuilds doesn't automatically mean staging, staging is mainly thought for stdenv big things afaik. So I think this is okay.

Also, the above failure seems to be from Rust not building again, not related to this PR (I didn't notice because I didn't test off the merge, ofborg does).
