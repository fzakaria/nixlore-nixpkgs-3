From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poor quality of aria2 package
Date: Thu, 01 Feb 2018 09:47:34 +0000
Message-ID: <34241.c362213380@nixpkgs.nixlore.dev>
In-Reply-To: <34241@nixpkgs.nixlore.dev>
References: <34241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34241#issuecomment-362213380
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if I find time... have to make it work for me first, the openport thing is one thing, but that there is basicly NO client to use it makes not much sense.

Why install a daemon you can't control :D I mean yes you can use uGet with it, but first thats not very obvious and 2nd if you use a gui for downloading you likely don't need a daemon anyway.

Thats the bigger problem and I found no good workaround for that yet, have to modify the package that it exposes the aria2rpc executable and requires its ruby dependencies.
