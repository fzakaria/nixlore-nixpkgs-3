From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: add access syscall
Date: Fri, 13 Feb 2015 07:24:49 +0000
Message-ID: <5874.c74214974@nixpkgs.nixlore.dev>
In-Reply-To: <5874@nixpkgs.nixlore.dev>
References: <5874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5874#issuecomment-74214974
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how. Mosix is a set of proprietary binaries. On top is `mosd` which calls `mosixd,  mosremoted` etc. and expect those binaries in known common directories. If I've missed some piece on patching other things than ELF, please tell me.
