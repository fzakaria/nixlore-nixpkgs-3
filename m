From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.construct-classes: fix build
Date: Fri, 01 Jan 2027 20:00:23 +0000
Message-ID: <607741.c8289689040@nixpkgs.nixlore.dev>
In-Reply-To: <607741@nixpkgs.nixlore.dev>
References: <607741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607741#issuecomment-8289689040
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like flit-core 4 works here, actually. Tested by building `electrum` -> `python3.14-trezor-0.20.2` -> `python3.14-construct-classes-0.2.3` closure.
