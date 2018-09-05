From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-*: Clean up crossStageStatic logic
Date: Wed, 05 Sep 2018 23:43:47 +0000
Message-ID: <46127.c418916335@nixpkgs.nixlore.dev>
In-Reply-To: <46127@nixpkgs.nixlore.dev>
References: <46127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46127#issuecomment-418916335
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  if "$crossStageStatic" == 1; then

That's an illegal syntax, you need either `test`, or `[`.
