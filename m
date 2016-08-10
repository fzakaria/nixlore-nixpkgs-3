From: "houqp" <houqp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackpages.tensorflow: 0.8.0 -> 0.9.0
Date: Wed, 10 Aug 2016 18:36:37 +0000
Message-ID: <17375.c238961473@nixpkgs.nixlore.dev>
In-Reply-To: <17375@nixpkgs.nixlore.dev>
References: <17375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17375#issuecomment-238961473
X-GitHub-Login: houqp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, 3.0.0b2 is a hardcoded dependency. Can we change the dependency in wheel? tensorflow is not built with non-standard google tooling so we can't change setup.py and build it from scratch.
