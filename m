From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rankwidth: init at 0.7
Date: Thu, 19 Apr 2018 06:28:05 +0000
Message-ID: <38802.c382625019@nixpkgs.nixlore.dev>
In-Reply-To: <38802@nixpkgs.nixlore.dev>
References: <38802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38802#issuecomment-382625019
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their Makefile has a `check` target, which currently does nothing. I think `doCheck = true` still makes sense in case tests are implemented in the future.
