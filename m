From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix kernel configuration merge
Date: Sat, 11 Apr 2020 03:27:17 +0000
Message-ID: <84032.c612312609@nixpkgs.nixlore.dev>
In-Reply-To: <84032@nixpkgs.nixlore.dev>
References: <84032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84032#issuecomment-612312609
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to fix `INET_TCP_DIAG`? For me `INET_TCP_DIAG? m` is set which should be correct since it is now an option, but I'm still getting `warning: option not set correctly: INET_TCP_DIAG (wanted 'm', got 'y')` still. Or is it expected to be like that?
