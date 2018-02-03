From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jinja2: 2.9.6 -> 2.10
Date: Sat, 03 Feb 2018 02:18:16 +0000
Message-ID: <34544.c362767248@nixpkgs.nixlore.dev>
In-Reply-To: <34544@nixpkgs.nixlore.dev>
References: <34544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34544#issuecomment-362767248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nox-review`, I get the error `configure: error: GNAT is required to build ada`. Seems to be a bootstrapping problem but neither do I know how to fix it nor do I think this is related to jinja2.
