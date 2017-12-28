From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Thu, 28 Dec 2017 22:27:13 +0000
Message-ID: <33148.r85891794@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#pullrequestreview-85891794
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good. Just nitpicks:

* Use dash instead of underscore in derivation names, so that Nix can parse the version.
* Rewrite the branch to be two commits: (1) adding yourself to lib/maintainers.nix and (2) adding the bitscope packages.
