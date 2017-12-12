From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.at-spi2-core: Set environment variable `NO_AT_BRIDGE=1` if disabled
Date: Tue, 12 Dec 2017 20:26:45 +0000
Message-ID: <32592.c351183608@nixpkgs.nixlore.dev>
In-Reply-To: <32592@nixpkgs.nixlore.dev>
References: <32592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32592#issuecomment-351183608
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added the missing parentheses around the two `mkIf … {…}` expressions. Now all checks are passing.
