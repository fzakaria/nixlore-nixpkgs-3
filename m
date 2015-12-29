From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg programs missing from "command-not-found"
Date: Tue, 29 Dec 2015 12:49:51 +0000
Message-ID: <11996.c167782507@nixpkgs.nixlore.dev>
In-Reply-To: <11996@nixpkgs.nixlore.dev>
References: <11996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11996#issuecomment-167782507
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't _use_ them myself, they are programs that I run once in a while when I need a dummy X client program. So it is an issue that I hit from time to time ("which attrpath should I use to get xeyes"?). But more importantly, I think everything that is built by the build farm should be advertised as such (i.e. be in the "command-not-found" database).

@vcunat: What do you suggest we do? Adding to the explicit platform list or the generator script?
