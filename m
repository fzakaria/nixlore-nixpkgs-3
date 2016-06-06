From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] accountsservice: refactor package and service
Date: Mon, 06 Jun 2016 09:47:51 +0000
Message-ID: <15893.c223914281@nixpkgs.nixlore.dev>
In-Reply-To: <15893@nixpkgs.nixlore.dev>
References: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893#issuecomment-223914281
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm would replacing with `${util-linux}/bin/nologin` be an option? I guess not since util-linux itself seems nixos-only :-/
@lethalman can you elaborate how that would work?
