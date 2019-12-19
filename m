From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/wireguard: init wg-quick
Date: Thu, 19 Dec 2019 16:46:24 +0000
Message-ID: <74504.c567568925@nixpkgs.nixlore.dev>
In-Reply-To: <74504@nixpkgs.nixlore.dev>
References: <74504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74504#issuecomment-567568925
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rebased on master
- replaced `lib.attrsets.recursiveUpdate` with `lib.mkMerge`
- pulled config merging logic into `common.nix`

Thanks @Ma27 for the review :)
