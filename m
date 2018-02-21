From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Wed, 21 Feb 2018 15:37:59 +0000
Message-ID: <31180.c367366686@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#issuecomment-367366686
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the commit message to reflect the bump to 15 (forgotten) and moved the program to python packages so that one can install the server for python2 and 3. I also fixed the tests that were not running and doing so realized a problem with upstream archive I notified here https://github.com/palantir/python-language-server/issues/269
