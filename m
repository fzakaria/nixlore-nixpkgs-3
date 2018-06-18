From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Mon, 18 Jun 2018 22:17:20 +0000
Message-ID: <37598.c398213182@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-398213182
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW build path for me seems to go through sqlalchemy, which is currently failing to build (failed test) w/musl but is fixed by bumping its version, see #42180 .  At least ran into this trying to build 8.2.2.
