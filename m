From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: fix sdk dir name issue
Date: Sat, 02 Sep 2017 19:21:16 +0000
Message-ID: <28868.c326764436@nixpkgs.nixlore.dev>
In-Reply-To: <28868@nixpkgs.nixlore.dev>
References: <28868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28868#issuecomment-326764436
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still failing for me https://gist.github.com/LnL7/b984350353bd924c53637e27dd8b7943

That looks like the issue from #26774. It might start working if you try a few more times. I've never actually seen it happen on Hydra before though.
