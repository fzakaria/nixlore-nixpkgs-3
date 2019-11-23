From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.cockroachdb: port to python
Date: Sat, 23 Nov 2019 14:02:33 +0000
Message-ID: <73934.r321911741@nixpkgs.nixlore.dev>
In-Reply-To: <73934@nixpkgs.nixlore.dev>
References: <73934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73934#pullrequestreview-321911741
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe this is what's causing that issue, this doesn't even need to be escaped.
Tested locally.
