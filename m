From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 22
Date: Wed, 15 Feb 2017 13:19:58 +0000
Message-ID: <22826.c280008605@nixpkgs.nixlore.dev>
In-Reply-To: <22826@nixpkgs.nixlore.dev>
References: <22826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22826#issuecomment-280008605
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graphviz: our version is newer in both master and 16.09. However, we carry an older version for compatibility which is only used by ```monotone-viz``` which had its most recent release in 2009. I suggest we simply mark ```graphviz_2_0``` as broken.
