From: "malb" <malb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Wed, 18 Dec 2019 10:53:40 +0000
Message-ID: <75796.c566981774@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566981774
X-GitHub-Login: malb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say doctests are likely going to be the main source of testing, so I'd say they matter. Of course, if it's just some numerical noise then that's not something to worry about, but in general I'd say our developers are more likely to write doctests than to update unit tests.
