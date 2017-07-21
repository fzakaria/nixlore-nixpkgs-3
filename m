From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 0.16.0 -> 0.17.0
Date: Fri, 21 Jul 2017 07:33:10 +0000
Message-ID: <27538.c316927539@nixpkgs.nixlore.dev>
In-Reply-To: <27538@nixpkgs.nixlore.dev>
References: <27538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27538#issuecomment-316927539
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw several test failures. I suppose some of them were already present in previous versions:

https://gist.github.com/Mic92/8a536efa753fd192a869fd40c968fbe1

My question is, why does the test suite still succeed despite of this failures? Are they critical?
If we do not care about test failures, why do we run the tests at all?
cc @ehmry @peterhoeg
