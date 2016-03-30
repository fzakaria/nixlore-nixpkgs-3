From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhvm: 3.6.0 -> 3.12.1
Date: Wed, 30 Mar 2016 18:52:55 +0000
Message-ID: <14151.c203577423@nixpkgs.nixlore.dev>
In-Reply-To: <14151@nixpkgs.nixlore.dev>
References: <14151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14151#issuecomment-203577423
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I've built it on 3 different machines and it built just fine with parallel make... I guess it's still missing some dependencies between files.

Disable the parallel building, it's the safest option.
