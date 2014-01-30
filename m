From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pypy broken
Date: Thu, 30 Jan 2014 12:58:18 +0000
Message-ID: <1634.c33685240@nixpkgs.nixlore.dev>
In-Reply-To: <1634@nixpkgs.nixlore.dev>
References: <1634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1634#issuecomment-33685240
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some racing conditions in `test_multiprocessing`, I would just remove those tests.
