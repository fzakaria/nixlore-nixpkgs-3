From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupytext: init at 0.8.4
Date: Wed, 19 Dec 2018 22:40:26 +0000
Message-ID: <52545.c448769516@nixpkgs.nixlore.dev>
In-Reply-To: <52545@nixpkgs.nixlore.dev>
References: <52545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52545#issuecomment-448769516
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency failures are due to a flaky path.py test (https://github.com/NixOS/nixpkgs/pull/52548). I wonder why it is now suddenly acting up on hydra *and* ofborg. Maybe there was some performance decrease, but that is hard to quantify deterministically.
