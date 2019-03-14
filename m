From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Thu, 14 Mar 2019 09:24:15 +0000
Message-ID: <55711.c472769124@nixpkgs.nixlore.dev>
In-Reply-To: <55711@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#issuecomment-472769124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the build of pyavm I get

> Ran 0 tests in 0.000s

Please add an appropriate `checkPhase` or, if there are no tests, set `doCheck = false` and add a comment with the reason.
