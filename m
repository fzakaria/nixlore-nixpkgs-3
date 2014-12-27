From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Sat, 27 Dec 2014 21:57:27 +0000
Message-ID: <5466.c68191399@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68191399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I thought all modules, also out-of-tree ones, were symlinked to the /run/current-system/[...] modules tree.

Yes, I do use a very simple/coarse grained sudo config :-)

Ok. I guess I should close this PR then and create an issue (reminder) to update the modprobe patch.
