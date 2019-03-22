From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.zeep: 3.2.0 -> 3.3.0
Date: Fri, 22 Mar 2019 22:45:22 +0000
Message-ID: <57469.c475806538@nixpkgs.nixlore.dev>
In-Reply-To: <57469@nixpkgs.nixlore.dev>
References: <57469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57469#issuecomment-475806538
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python2.pkgs.zeep

All of the Python 2 version's tests fail. @rvl Would you mind making a PR that makes the package use `pytest_3` and also enables the tests on Python 3?
