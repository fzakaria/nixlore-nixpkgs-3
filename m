From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sphinx make mode fails: `SyntaxError: invalid syntax`
Date: Mon, 06 Feb 2017 21:36:34 +0000
Message-ID: <22501.c277821490@nixpkgs.nixlore.dev>
In-Reply-To: <22501@nixpkgs.nixlore.dev>
References: <22501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22501#issuecomment-277821490
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add, if you execute `sphinx-build -M html . _build` in the nix shell, that will also fail with the same error. However, if you execute `sphinx-build -b html . _build` then it will succeed.
