From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Wed, 22 Oct 2014 20:44:07 +0000
Message-ID: <1424.c60152155@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60152155
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Oops you're quite correct...

Likewise an `sh` in the path could cause unexpected side effects...

Wout.
(on phone, sorry for brevity)
On Oct 22, 2014 10:35 PM, "Michael Raskin" notifications@github.com wrote:

> @wmertens https://github.com/wmertens But system() is also used in user
> applications with expectation that SHELL=python doesn't really truly break
> it
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60150853.
