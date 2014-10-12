From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: setuptools namespaces are broken (give collisions)
Date: Sun, 12 Oct 2014 12:04:38 +0000
Message-ID: <2412.c58793803@nixpkgs.nixlore.dev>
In-Reply-To: <2412@nixpkgs.nixlore.dev>
References: <2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-58793803
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major drawback of current design. Eggs  and wheels is how this is handled upstream. We should move forward with wheels, something that @chaoflow is working on.
