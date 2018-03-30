From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission: refactor preStart into script; add test
Date: Fri, 30 Mar 2018 16:56:04 +0000
Message-ID: <37329.c377569496@nixpkgs.nixlore.dev>
In-Reply-To: <37329@nixpkgs.nixlore.dev>
References: <37329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37329#issuecomment-377569496
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some nitpicks:

* The 2nd commit is logically a fixup. Please squash.
* Commits touching NixOS should have "nixos" prefix. E.g. "nixos/transmission: refactor".
* Commit subject lines should not end with a dot.
