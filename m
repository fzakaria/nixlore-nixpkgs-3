From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvcd: init at 0.1.4
Date: Mon, 14 Jan 2019 14:31:18 +0000
Message-ID: <53947.c454023926@nixpkgs.nixlore.dev>
In-Reply-To: <53947@nixpkgs.nixlore.dev>
References: <53947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53947#issuecomment-454023926
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please add an appropriate `checkPhase` or - if there are no tests - set `doCheck = false` and add a comment with the reason.
