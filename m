From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] afl: fix build, by switch to gcc as compiler
Date: Sun, 18 Feb 2018 02:19:22 +0000
Message-ID: <34802.c366487297@nixpkgs.nixlore.dev>
In-Reply-To: <34802@nixpkgs.nixlore.dev>
References: <34802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34802#issuecomment-366487297
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this (with `afl-gcc`, not `afl-clang` nor `afl-clang-fast`) and seemed to work.
