From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest: Revert "4.6.5 -> 5.1.0 in case of Python 3"
Date: Tue, 10 Sep 2019 18:04:48 +0000
Message-ID: <68436.c530053997@nixpkgs.nixlore.dev>
In-Reply-To: <68436@nixpkgs.nixlore.dev>
References: <68436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68436#issuecomment-530053997
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The better solution be to just disable the tests that aren't compatible.

Well, after we've reverted the update, then we can disable those test suites that turn out to depend on pytest-5.x features.
