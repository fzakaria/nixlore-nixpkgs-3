From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.matomo: port to python
Date: Sun, 01 Dec 2019 17:56:26 +0000
Message-ID: <74756.c560137187@nixpkgs.nixlore.dev>
In-Reply-To: <74756@nixpkgs.nixlore.dev>
References: <74756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74756#issuecomment-560137187
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiwi I think the 1VM thing is how NixOS tests work and shouldn't be a problem because persistent storage is wiped between runs? Not sure though. Only disadvantage I see is that `nix-build nixos/tests/matomo.nix` runs both tests in parallel and it's impossible to distinguish which is which.
