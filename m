From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 24 Nov 2018 02:07:34 +0000
Message-ID: <50618.c441337389@nixpkgs.nixlore.dev>
In-Reply-To: <50618@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#issuecomment-441337389
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An `rpcpassword` option would be nice because it's more common than `rpcauth`.

@jonasnick I deliberately omitted that because that would have the plaintext password in the config file, whereas `rpcauth` is the HMAC-SHA-256.
