From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: upgrade cargo fetcher and cargoSha256
Date: Sun, 16 Feb 2020 19:11:28 +0000
Message-ID: <80243.c586741610@nixpkgs.nixlore.dev>
In-Reply-To: <80243@nixpkgs.nixlore.dev>
References: <80243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80243#issuecomment-586741610
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, I will take a look and see what's up.  Right now my script is just running `nix-build -A $attr` prior to sending the PR; I think I'll bump it to do a full `nix-review wip` first and only open a PR if everything looks good!
