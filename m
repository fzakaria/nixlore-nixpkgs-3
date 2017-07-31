From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: 5.6 -> 5.8
Date: Mon, 31 Jul 2017 23:19:54 +0000
Message-ID: <27636.c319223703@nixpkgs.nixlore.dev>
In-Reply-To: <27636@nixpkgs.nixlore.dev>
References: <27636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27636#issuecomment-319223703
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this, it's actually a regression because now pypy can't be built by pypy anymore ...
maybe we need to replicate the behavior of `python.interpreter` as part of this PR. What do you think, @FRidh ?
