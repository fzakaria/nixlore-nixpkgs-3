From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: merge with libqrencode
Date: Tue, 01 Jan 2019 16:36:15 +0000
Message-ID: <53149.c450741917@nixpkgs.nixlore.dev>
In-Reply-To: <53149@nixpkgs.nixlore.dev>
References: <53149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53149#issuecomment-450741917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the tests do not run in `make check`, we need to invoke `tests/test_basic.sh`.
