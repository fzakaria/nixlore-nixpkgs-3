From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on latest master if compiled with a AMD EPYC 7401P CPU
Date: Sun, 05 Apr 2020 18:43:34 +0000
Message-ID: <84283.c609462875@nixpkgs.nixlore.dev>
In-Reply-To: <84283@nixpkgs.nixlore.dev>
References: <84283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84283#issuecomment-609462875
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected Firefox.

First bad revision:
https://hg.mozilla.org/releases/mozilla-release/rev/71c122ac0ca73391866b1ef19f4f82bc2d28568b
