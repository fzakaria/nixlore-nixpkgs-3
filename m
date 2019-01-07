From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Racket_doesn=E2=80=99t_install_on_darwin?=
Date: Mon, 07 Jan 2019 01:10:45 +0000
Message-ID: <53389.c451794143@nixpkgs.nixlore.dev>
In-Reply-To: <53389@nixpkgs.nixlore.dev>
References: <53389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53389#issuecomment-451794143
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's more complicated. Racket needs to have a `config.rktd` that defines `lib-search-dirs`.

Until then, it is a bug that `racket` claims to support darwin. `racket-minimal` does, but `racket` doesn't.
