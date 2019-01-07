From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Racket_doesn=E2=80=99t_install_on_darwin?=
Date: Mon, 07 Jan 2019 16:53:49 +0000
Message-ID: <53389.c452002068@nixpkgs.nixlore.dev>
In-Reply-To: <53389@nixpkgs.nixlore.dev>
References: <53389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53389#issuecomment-452002068
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I would accept the removal of darwin from `platforms` as a reasonable (if not ideal) resolution to this.

What I think I’d really like to see is the ability to do something like `racketWithPackages [drracket frtime pie]`, which I _think_ would be built on `racket-minimal` anyway. And it seems like that approach may already be feasible (modulo “a whole bunch of caveats”), given @clacke’s comment on the other issue.
