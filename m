From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.itanium_demangler: init at 1.0
Date: Tue, 10 Sep 2019 19:20:45 +0000
Message-ID: <68425.c530082221@nixpkgs.nixlore.dev>
In-Reply-To: <68425@nixpkgs.nixlore.dev>
References: <68425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68425#issuecomment-530082221
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sill, there were no tests executing...

So now, the expression:
  * Uses `fetchFromGitHub`;
  * Has a `checkPhase` to do `pytest tests/test.py`.
