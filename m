From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.0.11 -> 2.0.12
Date: Thu, 21 Jul 2016 21:37:57 +0000
Message-ID: <17159.c234392052@nixpkgs.nixlore.dev>
In-Reply-To: <17159@nixpkgs.nixlore.dev>
References: <17159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17159#issuecomment-234392052
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [travis job](https://travis-ci.org/NixOS/nixpkgs/jobs/146480360) shows that this PR tries to build 3807 derivations. This is probably due to `gnutls` that depends on `guile`.
