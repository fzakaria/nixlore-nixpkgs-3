From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 21:41:58 +0000
Message-ID: <7899.c103675515@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103675515
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson thanks for the excellent work. Your expression builds for me as well. I was able to switch `CC=/usr/bin/gcc` with `CC=clang` and it still works, without the impurity. `/usr/bin/gcc` is actually just clang on Darwin anyway. I'll take the time to look into the expressions more closely later tonight or tomorrow. Maybe we can merge these gfortran expressions.
