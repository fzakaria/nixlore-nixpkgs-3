From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Wed, 09 Dec 2015 13:26:49 +0000
Message-ID: <1248.c163230741@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-163230741
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no `resolv.conf` and `nsswitch.conf`.

Also, looking at the traces, can you show the output of `echo $LD_LIBRARY_PATH`?
