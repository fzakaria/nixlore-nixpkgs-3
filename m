From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 16:57:35 +0000
Message-ID: <66762.c522664112@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522664112
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But I agree now this idea is bad. I've tried to use `pkgsMusl.python3.withPackages` and it turns out, that something somewhere still brings regular `pkgs.python3` into closure, which is another case for investigation, not related to this PR.

I think having `python3Minimal` for `glibc` systems is nice and useful; of course, if it has some extra conditionals to make sure its use via `pkgsMusl` works better, it's also useful.
