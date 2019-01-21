From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Mon, 21 Jan 2019 06:14:01 +0000
Message-ID: <54404.c455959525@nixpkgs.nixlore.dev>
In-Reply-To: <54404@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#issuecomment-455959525
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I remove the checkInputs then?

I think you can leave them in the possibility of a tarball being distributed.

> Also I notice that pytestrunner is actually part of setup_requires so that should be in buildInputs and not propagatedBuildInputs right?

See https://github.com/NixOS/nixpkgs/pull/54403#pullrequestreview-194452601
