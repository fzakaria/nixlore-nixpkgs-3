From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mscgen: add darwin to meta.platforms
Date: Fri, 28 Jun 2019 18:51:13 +0000
Message-ID: <63868.r255924597@nixpkgs.nixlore.dev>
In-Reply-To: <63868@nixpkgs.nixlore.dev>
References: <63868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63868#pullrequestreview-255924597
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe that sandbox'ing is enabled by default these days, so it's a bit of a problem that the build doesn't work in that environment. In any case the failure is a sure indication of an impurity in the build system and/or the test scripts.
