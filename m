From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix running under grsecurity
Date: Mon, 10 Nov 2014 16:17:11 +0000
Message-ID: <4906.c62408455@nixpkgs.nixlore.dev>
In-Reply-To: <4906@nixpkgs.nixlore.dev>
References: <4906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4906#issuecomment-62408455
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, llvm depends on valgrind, mesa depends on llvm, xorg depends on mesa, and a bunch of things depend on xorg?
