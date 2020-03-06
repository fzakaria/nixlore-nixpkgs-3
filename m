From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: 2020.02 -> 2020.02.1
Date: Fri, 06 Mar 2020 01:03:38 +0000
Message-ID: <81821.c595523655@nixpkgs.nixlore.dev>
In-Reply-To: <81821@nixpkgs.nixlore.dev>
References: <81821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81821#issuecomment-595523655
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please break this into 3 different PRs, one for each package bump

The versions of `rakudo` -> `nqp` -> `moarvm` are tighly linked, so individual PRs for each of them will likely fail to build. They should be bumped together.
