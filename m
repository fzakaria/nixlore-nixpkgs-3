From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/wireguard: init wg-quick
Date: Mon, 30 Dec 2019 21:56:09 +0000
Message-ID: <74504.c569807788@nixpkgs.nixlore.dev>
In-Reply-To: <74504@nixpkgs.nixlore.dev>
References: <74504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74504#issuecomment-569807788
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spotted some issues after I asked :grin:

- fixed typo in `all-tests.nix` (missing `.nix` in path to `wg-quick` test file)
- clearer naming for shared code (`common.nix` -> `make-peer.nix`)

rebased on master and made the above changes. I think this should be good to go now :slightly_smiling_face:
