From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: 6.1.4.2 -> 6.1.5.2, 6.2.1.2
Date: Mon, 11 Mar 2019 13:12:34 +0000
Message-ID: <57266.c471532464@nixpkgs.nixlore.dev>
In-Reply-To: <57266@nixpkgs.nixlore.dev>
References: <57266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57266#issuecomment-471532464
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Still seems to work for me.

As for Fresh tests: so far I am working on disabling some of them, because 2-pixel rendering problems… (I think even upstream developers sometimes complain about fragileness of some tests). I want _most_ tests to pass, and there are some failures we accept but dislike, but rendering differences are not even disappointing.

But you could have mentioned exact test name so I can kill it too and not wait for my rebuild!
