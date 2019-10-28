From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: cannot open links
Date: Mon, 28 Oct 2019 11:40:45 +0000
Message-ID: <71249.c546908635@nixpkgs.nixlore.dev>
In-Reply-To: <71249@nixpkgs.nixlore.dev>
References: <71249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71249#issuecomment-546908635
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj thanks a lot for testing, but I'm still getting the same issue.
There is something that works for me, I uncommented this line:

https://github.com/NixOS/nixpkgs/blob/d0d5884ba5695c16bae169598a792d93b2f67bc5/pkgs/applications/misc/zathura/core/default.nix#L27

and set it to `disable`, and now I can open the links. I don't understand why we get different results. I'm also using nixpkgs master.
