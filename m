From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapped gcc -V error message is not correct
Date: Fri, 04 Aug 2017 15:58:26 +0000
Message-ID: <26556.c320285961@nixpkgs.nixlore.dev>
In-Reply-To: <26556@nixpkgs.nixlore.dev>
References: <26556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26556#issuecomment-320285961
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. 
If I remember well, the problem was that `autoconf` tests the version of `gcc` by executing `gcc -V` adn its output was not the expected one. Ok... I should have mentionned this in the issue:/
