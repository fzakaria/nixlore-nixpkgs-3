From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 25 May 2021 14:49:31 +0000
Message-ID: <86967.r667929259@nixpkgs.nixlore.dev>
In-Reply-To: <86967@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#pullrequestreview-667929259
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am successfully using this to work around an issue when combining [impermanence](https://github.com/nix-community/impermanence/issues/22#issuecomment-847879359) and [agenix](https://github.com/ryantm/agenix/issues/45#issuecomment-847852593)

It's working beautifully so I believe it is ready for merging

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
