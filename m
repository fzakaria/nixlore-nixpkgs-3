From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv failing to build
Date: Tue, 07 Nov 2017 23:24:33 +0000
Message-ID: <31369.c342657894@nixpkgs.nixlore.dev>
In-Reply-To: <31369@nixpkgs.nixlore.dev>
References: <31369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31369#issuecomment-342657894
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `make[1]: *** [Makefile:4480: check-TESTS] Error 1`
I guess the build was done but it failed in the tests. Apparently those tests were known to fail randomly on Darwin before... #23651
