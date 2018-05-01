From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: disable tests because of TimeoutErrors
Date: Tue, 01 May 2018 19:11:41 +0000
Message-ID: <39826.c385760951@nixpkgs.nixlore.dev>
In-Reply-To: <39826@nixpkgs.nixlore.dev>
References: <39826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39826#issuecomment-385760951
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildbot does not build on aarch64 because of aborted tests.

> Disabled tests by doCheck = false.

Then why not disable the tests just for aarch64 ?
