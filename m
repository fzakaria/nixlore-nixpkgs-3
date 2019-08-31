From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sat, 31 Aug 2019 19:03:38 +0000
Message-ID: <67845.c526857449@nixpkgs.nixlore.dev>
In-Reply-To: <67845@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#issuecomment-526857449
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a second iteration, keeping the static user, but using `StateDirectory=redis` - we can't use `DynamicUser` with file socket support.
