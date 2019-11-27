From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20191012 -> 0.0.20191127
Date: Wed, 27 Nov 2019 23:14:50 +0000
Message-ID: <74347.c559281925@nixpkgs.nixlore.dev>
In-Reply-To: <74347@nixpkgs.nixlore.dev>
References: <74347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74347#issuecomment-559281925
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `wg-quick` service is not starting anymore because of this PR. `iptables` is a new dependency and it was not added to PATH.
