From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytjon.pkgs.wptserve: correctly fix build
Date: Sun, 03 Mar 2019 11:18:53 +0000
Message-ID: <56743.c469012950@nixpkgs.nixlore.dev>
In-Reply-To: <56743@nixpkgs.nixlore.dev>
References: <56743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56743#issuecomment-469012950
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want, we can use `fetchFromGitHub` or ask upstream to include the tests in the PyPI tarball in order to add a `checkPhase`.
