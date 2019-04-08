From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aws-lambda-builders: init at 0.2.1
Date: Mon, 08 Apr 2019 02:59:09 +0000
Message-ID: <59089.r223627224@nixpkgs.nixlore.dev>
In-Reply-To: <59089@nixpkgs.nixlore.dev>
References: <59089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59089#pullrequestreview-223627224
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking at their `Makefile` I think we should be running the tests like
```
pytest tests/functional
```

in the `checkPhase`.
