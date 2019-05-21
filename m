From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indent: 2.2.10 -> 2.2.12
Date: Tue, 21 May 2019 18:22:05 +0000
Message-ID: <61808.r240220968@nixpkgs.nixlore.dev>
In-Reply-To: <61808@nixpkgs.nixlore.dev>
References: <61808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61808#pullrequestreview-240220968
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like this doesn't build on Darwin for some reason: https://logs.nix.ci/?key=nixos/nixpkgs.61808&attempt_id=f4f37ee3-367c-4f22-b0e7-5b3e09114e24 That is a blocker, as it is in such a large number of closures.
