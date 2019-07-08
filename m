From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/loki: add module and test
Date: Mon, 08 Jul 2019 14:17:06 +0000
Message-ID: <63877.c509243915@nixpkgs.nixlore.dev>
In-Reply-To: <63877@nixpkgs.nixlore.dev>
References: <63877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63877#issuecomment-509243915
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @globin I extended the assertion to forbid having both `configuration` and `configFile` defined.
I also rebased on the current master.
