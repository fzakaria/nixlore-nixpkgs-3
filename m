From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add runPhase function
Date: Sun, 11 Dec 2016 13:18:34 +0000
Message-ID: <21060.c266281575@nixpkgs.nixlore.dev>
In-Reply-To: <21060@nixpkgs.nixlore.dev>
References: <21060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21060#issuecomment-266281575
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another solution for this behaviour would be to do this in the functions for each phase, that way we would get the expected behaviour without having to use the `runPhase` function.
