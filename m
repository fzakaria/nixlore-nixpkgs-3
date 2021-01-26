From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7 venv fails to create a venv
Date: Tue, 26 Jan 2021 11:33:30 +0000
Message-ID: <77614.c767484477@nixpkgs.nixlore.dev>
In-Reply-To: <77614@nixpkgs.nixlore.dev>
References: <77614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77614#issuecomment-767484477
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue sometimes happen again. Using `virtualenv .venv` instead of `python -m venv .venv` is indeed a workaround.
