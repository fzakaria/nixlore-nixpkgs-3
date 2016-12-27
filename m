From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Tue, 27 Dec 2016 19:12:40 +0000
Message-ID: <21393.c269369284@nixpkgs.nixlore.dev>
In-Reply-To: <21393@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#issuecomment-269369284
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python is needed for the GHC testsuite.

Do we run that test suite? I believe the expression has `doCheck = false`? Am I missing something?
