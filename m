From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Tue, 28 May 2019 12:24:52 +0000
Message-ID: <61321.c496494207@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-496494207
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (This should probably go to staging)

Agreed, I am keeping this against master so I can compare the test results wit those of hydra. Otherwise we are in the stdenv-rebuild game all the time (and other breaking changes as well).

The final stage of this PR will go into staging.
