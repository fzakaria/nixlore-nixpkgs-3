From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build ghci-ng
Date: Mon, 09 Nov 2015 19:39:57 +0000
Message-ID: <10897.c155168691@nixpkgs.nixlore.dev>
In-Reply-To: <10897@nixpkgs.nixlore.dev>
References: <10897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10897#issuecomment-155168691
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghci-ng` depends on rather specific, outdated versions of its build inputs, and we don't have those versions in Nixpkgs, nor can we easily provide them. IMHO, the package should be update upstream. Once a new release show up on Hackage, we'll have it in Nixpks within a couple of hours.
