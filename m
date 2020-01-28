From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: do not overlay OUT_PATH on src/
Date: Tue, 28 Jan 2020 14:34:54 +0000
Message-ID: <78706.c579274459@nixpkgs.nixlore.dev>
In-Reply-To: <78706@nixpkgs.nixlore.dev>
References: <78706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78706#issuecomment-579274459
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should also fix #74071. Just hoping that nothing depends on the old, odd behavior. Good luck! :)

One of my short-term goals is going to be a `topN` rust crates build against latest crate2nix & buildRustCrate to have a bit more visibility on the impact of such changes. I compiled a few projects with this change and they all didn't fail. I am very confident (right now) that this change will not break more then what was broken before.
