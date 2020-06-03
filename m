From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: add erlang_nox
Date: Wed, 03 Jun 2020 12:21:48 +0000
Message-ID: <54928.c638161324@nixpkgs.nixlore.dev>
In-Reply-To: <54928@nixpkgs.nixlore.dev>
References: <54928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54928#issuecomment-638161324
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I use this too, but adding erlang_nox will make hydra build beam packages with erlang_nox and produce pre-build packages right ? (I'm not sure about this thinking )

In that case this PR should also make the other variants (e.g. `_javac`) and these variants for all available versions of Erlang/OTP available.
