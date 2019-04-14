From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Sun, 14 Apr 2019 16:04:15 +0000
Message-ID: <59347.r226402007@nixpkgs.nixlore.dev>
In-Reply-To: <59347@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#pullrequestreview-226402007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm seeing
> Ran 0 tests in 0.001s

Was this the case before? We should set `doCheck = false` and add a comment with the reason if there are no tests.
