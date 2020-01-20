From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: add openssh to PATH
Date: Mon, 20 Jan 2020 14:40:32 +0000
Message-ID: <78107.c576303612@nixpkgs.nixlore.dev>
In-Reply-To: <78107@nixpkgs.nixlore.dev>
References: <78107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78107#issuecomment-576303612
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @johanot is right - and I think morph should work fine for actions not requiring ssh (like `morph build`), but complain if we try to deploy without the `ssh` binary in `$PATH`.

Aaah, right, i'm closing this PR then. Sorry for the fuss!

Just for the reference: https://github.com/DBCDK/morph/issues/102
