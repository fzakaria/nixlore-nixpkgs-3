From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2: 2.5.4 -> 2.6.1
Date: Mon, 22 Feb 2016 12:15:15 +0000
Message-ID: <13034.c187148474@nixpkgs.nixlore.dev>
In-Reply-To: <13034@nixpkgs.nixlore.dev>
References: <13034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13034#issuecomment-187148474
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good. Then what's next is to disable that specific test, either by telling the test runner not to test that specific test, by changing the source of the test so it won't be recognized as a test or by completely removing the test from the code. And it would be good if you could report the issue upstream and include a reference to the issue in the Nix expression.
