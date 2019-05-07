From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicity: enable tests
Date: Tue, 07 May 2019 22:48:56 +0000
Message-ID: <60956.c490282377@nixpkgs.nixlore.dev>
In-Reply-To: <60956@nixpkgs.nixlore.dev>
References: <60956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60956#issuecomment-490282377
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those tests are taking quite a long time (a lot more than the build itself).
On x64: `Ran 418 tests in 796.066s`
On aarch64: `Ran 418 tests in 672.078s`

And unfortunately it still fails on Darwin
