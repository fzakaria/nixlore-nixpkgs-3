From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Wed, 31 Oct 2018 16:59:48 +0000
Message-ID: <48378.c434766682@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434766682
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg I think thanks to mypy we have now best of both worlds: We have static type checking, but due its dynamic nature we can still use `import pdb; pdb.set_trace()` to understand environmental problems that are not covered by type systems. The switch from Perl to Python seems to attract way more code reviews then we used to have otherwise. But apart from that we should probably have no longer bike-shed discussions in this pull request as it disrupts the code review.
