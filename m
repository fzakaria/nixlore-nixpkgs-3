From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.18 -> 0.2.19
Date: Tue, 08 Oct 2019 21:20:11 +0000
Message-ID: <70697.r299057101@nixpkgs.nixlore.dev>
In-Reply-To: <70697@nixpkgs.nixlore.dev>
References: <70697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70697#pullrequestreview-299057101
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments and questions:

- `spotifyd --version` outputs `spotifyd 0.2.18`. As far as I can tell upstream forgot to bump the version before release.

- Did you check that the spotifyd service module still works as expected?

- Perhaps add yourself as maintainer for the spotifyd service module as well (if you do use it)?
