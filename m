From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Thu, 20 Dec 2018 20:34:08 +0000
Message-ID: <52580.r187173367@nixpkgs.nixlore.dev>
In-Reply-To: <52580@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#pullrequestreview-187173367
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm seeing you've disabled tests in all of these packages because they aren't distributed from PyPI.

Usually in that case I'd recommend not fetching from PyPI and instead using the github source with `fetchFromGitHub`.

Also any dependencies needed for tests should be in `checkInputs`.
