From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsbeuter: add dev expression
Date: Sun, 17 Nov 2013 11:11:05 +0000
Message-ID: <1211.c28646604@nixpkgs.nixlore.dev>
In-Reply-To: <1211@nixpkgs.nixlore.dev>
References: <1211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1211#issuecomment-28646604
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed with a typo fix, maintiners => maintainers, caught by this `nix-env -f . -qa \* --meta --xml --drv-path --show-trace >/dev/null`.
