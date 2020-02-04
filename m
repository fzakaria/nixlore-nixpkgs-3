From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 04 Feb 2020 20:21:10 +0000
Message-ID: <78640.c582097091@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-582097091
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because the only way to extract information out of Nix (for a NixOS build) is via derivations

Currently. It's basically one `nix-instantiate` call away. The rest is performance optimization.

https://github.com/NixOS/nix/issues/8 is an interesting idea, but unlikely to become successful. I'd love to be proven wrong, but the status quo of an unencumbered nix store seems quite attractive.

To return to the PR topic :) It looks like it's going to be a good change.
