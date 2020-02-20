From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Thu, 20 Feb 2020 13:49:28 +0000
Message-ID: <79174.c589034061@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-589034061
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> julia test failed

This looks like it this issue: https://github.com/JuliaLang/julia/issues/32377
The workaround seems to be to use multiple threads to build julia. How many threads are you using to build it?
Alternatively we can think about skipping that particular test, although I don't know how from the top of my hat.

EDIT: Grammar
