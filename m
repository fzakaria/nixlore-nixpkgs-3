From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-stdenv: fix default stdlib
Date: Sun, 03 Sep 2017 02:14:34 +0000
Message-ID: <28870.c326779948@nixpkgs.nixlore.dev>
In-Reply-To: <28870@nixpkgs.nixlore.dev>
References: <28870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28870#issuecomment-326779948
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I suppose, though the flags will be repeated when more the cc-wrapper takes on multiple roles. I think going straight to defining the salted var like I described is cleanest for now---I'll just look forward to the day when we can remove all `CXXSTDLIB_*`.
