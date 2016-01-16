From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Improvements for Erlang support in Nix
Date: Sat, 16 Jan 2016 16:11:47 +0000
Message-ID: <12409.c172220073@nixpkgs.nixlore.dev>
In-Reply-To: <12409@nixpkgs.nixlore.dev>
References: <12409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12409#issuecomment-172220073
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the `rebar3-3.0.0-beta.4` build appears to depend on the impure path `/usr/bin/env`, which does not exist: http://hydra.cryp.to/build/1554124/nixlog/1/raw. Thus, _all_ builds fail. :-(
