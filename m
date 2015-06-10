From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Wed, 10 Jun 2015 17:21:05 +0000
Message-ID: <6390.c110842612@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-110842612
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status of the issue: If you simply install GHC and use it, it fails to find `math.h`, meaning you can't compile anything outside of a project that uses `shell.nix` or some such.  Now, perhaps I see this because I installed my global GHC using `myEnvFun`, I'm not sure.
