From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.8.26 -> 1.8.27
Date: Wed, 17 Apr 2019 22:17:58 +0000
Message-ID: <59794.c484282082@nixpkgs.nixlore.dev>
In-Reply-To: <59794@nixpkgs.nixlore.dev>
References: <59794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59794#issuecomment-484282082
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to apply https://github.com/ethereum/go-ethereum/pull/19183 to fix the aarch64 build failure.
