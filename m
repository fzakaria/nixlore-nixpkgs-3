From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: force use of pytest_3
Date: Sun, 28 Apr 2019 09:57:42 +0000
Message-ID: <60326.r231459466@nixpkgs.nixlore.dev>
In-Reply-To: <60326@nixpkgs.nixlore.dev>
References: <60326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60326#pullrequestreview-231459466
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks correct, see above comment though.

Can you also change the `py.test` command in the `checkPhase` to `pytest`?
It's the old command.
