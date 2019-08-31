From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sat, 31 Aug 2019 20:09:50 +0000
Message-ID: <67845.c526861878@nixpkgs.nixlore.dev>
In-Reply-To: <67845@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#issuecomment-526861878
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated, now uses `StateDirectory` and `RuntimeDirectory`, but keeps a non-dynamic user. Also updated the test to try connecting over the socket as well.
