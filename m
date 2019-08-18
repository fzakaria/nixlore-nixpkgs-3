From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Sun, 18 Aug 2019 22:03:36 +0000
Message-ID: <66741.c522359809@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-522359809
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't really care about `ModuleBuild`, I just want `git` to cross-compile out of the box. Maybe the best solution is just to set `perlSupport = false` when cross-compiling, or disable `git-instaweb`.
