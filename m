From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: Fix compilation when using clang60
Date: Wed, 04 Dec 2019 15:54:12 +0000
Message-ID: <74979.c561707121@nixpkgs.nixlore.dev>
In-Reply-To: <74979@nixpkgs.nixlore.dev>
References: <74979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74979#issuecomment-561707121
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just set `NIX_CFLAGS_COMPILE = "-Wno-reserved-user-defined-literal";` instead.
