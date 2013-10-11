From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Fri, 11 Oct 2013 11:00:04 +0000
Message-ID: <834.c26129144@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-26129144
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never used ipython and I don't know much about it, but I guess
that, yes, it would be better for ipython to refer to the wrapper script
instead of the unwrapped python binary. Otherwise, ipython won't know
about the extraLibs that have been configured in the wrapper's
environment.
