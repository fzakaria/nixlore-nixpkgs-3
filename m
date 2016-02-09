From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchdarcs: Host resolving seems to fail in some cases
Date: Tue, 09 Feb 2016 12:57:21 +0000
Message-ID: <12868.c181853699@nixpkgs.nixlore.dev>
In-Reply-To: <12868@nixpkgs.nixlore.dev>
References: <12868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12868#issuecomment-181853699
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo As I said, locally it’s perfectly fine, but from the hydra it doesn’t work.
It’s a problem with hostname resolving of `darcs`.
