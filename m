From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 21:57:41 +0000
Message-ID: <54813.c458723392@nixpkgs.nixlore.dev>
In-Reply-To: <54813@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#issuecomment-458723392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building androguard, I get
> Ran 0 tests in 0.000s

Hence, a proper `checkPhase` needs to be added or - if there are no tests - `doCheck = false` should be set and a comment with the reason be added.
