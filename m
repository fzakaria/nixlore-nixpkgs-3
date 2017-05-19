From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Put apple-source-releases in Hydra
Date: Fri, 19 May 2017 03:31:49 +0000
Message-ID: <25200.c302599853@nixpkgs.nixlore.dev>
In-Reply-To: <25200@nixpkgs.nixlore.dev>
References: <25200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25200#issuecomment-302599853
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lnl7 I'm wondering if something else is going on here. Maybe Hydra isn't working right with derivations that are darwin only? I've had a similar issue with another top level derivation like that.
