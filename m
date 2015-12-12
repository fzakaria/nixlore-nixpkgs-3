From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] Add erlang modules based on Hex.pm and rebar3
Date: Sat, 12 Dec 2015 11:36:40 +0000
Message-ID: <11614.c164140332@nixpkgs.nixlore.dev>
In-Reply-To: <11614@nixpkgs.nixlore.dev>
References: <11614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11614#issuecomment-164140332
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That merge should go to _master_, not to the release-15.09 branch. We can cherry-pick from master back into the release-15.09 branch later, once we're sure the code is stable, but I wouldn't do that initially.
