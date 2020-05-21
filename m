From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Thu, 21 May 2020 15:07:52 +0000
Message-ID: <88456.c632138803@nixpkgs.nixlore.dev>
In-Reply-To: <88456@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#issuecomment-632138803
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or make it use stdlib venv instead?

Well, check that comment from pre-commit author https://github.com/pre-commit/pre-commit/issues/1114#issuecomment-519981024, basically pre-commit can be configured to use venv but not having virtualenv is considered: *outside the supported setup*, thus I made it use virtualenv to match setups outside nix.
