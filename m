From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ikiwiki test suite is broken
Date: Wed, 02 Sep 2015 10:51:07 +0000
Message-ID: <9473.c137027699@nixpkgs.nixlore.dev>
In-Reply-To: <9473@nixpkgs.nixlore.dev>
References: <9473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9473#issuecomment-137027699
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duh, perl packages have hard-coded references to `pkgs` instead of taking arguments that can be overridden. Weird.
