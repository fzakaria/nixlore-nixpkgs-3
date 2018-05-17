From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix/tryton update
Date: Thu, 17 May 2018 06:49:18 +0000
Message-ID: <40606.c389763011@nixpkgs.nixlore.dev>
In-Reply-To: <40606@nixpkgs.nixlore.dev>
References: <40606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40606#issuecomment-389763011
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

You need to specify an appropriate `checkPhase`. If there are no tests, please set `doCheck = false` and add a comment on why they are disabled.
