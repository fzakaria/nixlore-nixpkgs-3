From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: turn off tests if network is 2.5
Date: Sun, 04 May 2014 10:48:29 +0000
Message-ID: <2493.c42130029@nixpkgs.nixlore.dev>
In-Reply-To: <2493@nixpkgs.nixlore.dev>
References: <2493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2493#issuecomment-42130029
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even httpdShed would compile, the test suite of HTTP 4000.2.13 doesn't: https://github.com/haskell/HTTP/issues/60

I've turned the test suite off entirely in a2ae6eb.
