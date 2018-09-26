From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical ISOs and OVAs are too large
Date: Wed, 26 Sep 2018 21:23:54 +0000
Message-ID: <47292.c424874634@nixpkgs.nixlore.dev>
In-Reply-To: <47292@nixpkgs.nixlore.dev>
References: <47292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47292#issuecomment-424874634
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be the only qt framework without a dev output though. The default for qt modules is "dev" and "out". Not sure if avoiding it for qtgraphicaleffects was intentional though? (qtdoc is also out-only)

/cc @ttuegel
