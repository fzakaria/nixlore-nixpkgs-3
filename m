From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 22:44:45 +0000
Message-ID: <608718.c8202338467@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#issuecomment-8202338467
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229224445.lkw7SsnsFZ2OeEFg7rcK9O_ottgvxd6x2-j6629MfcY@z>

> I think we'll prioritize this one, and then I'll build one on top of this updating [gssapi](https://salsa.debian.org/ssh-team/openssh-gssapi/) and [hpn](https://github.com/freebsd/freebsd-ports/tree/main/security/openssh-portable) which just kicked over.
> 
> (Alternatively, if you want to update them here, go ahead 😃)

Updated GSSAPI here, but it seems like FreeBSD [dropped the HPN patch](https://github.com/freebsd/freebsd-ports/commit/ab11549f987e3fdd12f14614cf89539998acd039) for being unmaintained. The [last revision](https://github.com/freebsd/freebsd-ports/commit/d238b2ef69a0084534ebf3a33c4b96a489e87453) still applies, but should we just drop `openssh_hpn`?
