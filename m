From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: init at 8.8.1
Date: Thu, 06 Jun 2019 13:01:21 +0000
Message-ID: <62509.c499483583@nixpkgs.nixlore.dev>
In-Reply-To: <62509@nixpkgs.nixlore.dev>
References: <62509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62509#issuecomment-499483583
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I see where the complication comes in here. I did try to run the cpu test suite (pts/cpu) with nix-shell but some tests fail to compile. That seems more complicated to fix since it would require patching of the build script? How about this: let's merge the base version since it seems to work in principle. You could then open an issue with a list of tests that need to be fixed and we could try fix test-suite by test-suite.
