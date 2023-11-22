From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Wed, 22 Nov 2023 18:11:01 +0000
Message-ID: <18995.c1823251041@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1823251041
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Chris Pickard ***@***.***> writes:

> I got weren't even close to the issue (which is that fortify was turned on) so it took a long time to
> search random phrases and then eventually stumble on this issue. we have to do something about this.

Is there a problem of this issue not being on the radar of people
"in charge" of gcc in nixpkgs? Can't imagine that to be the case, yet
all I see is this thread getting longer with more frustration and no
update from the toolchain derivation maintainers. To be fair this
issue was incorrectly marked as resolved a while ago...
